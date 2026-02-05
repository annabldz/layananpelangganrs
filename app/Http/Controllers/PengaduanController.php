<?php

namespace App\Http\Controllers;

use App\Models\Dokter;
use App\Models\KategoriPengaduan;
use App\Models\Pengaduan;
use App\Models\PengaduanLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;

class PengaduanController extends Controller
{
    public function __construct()
    {
        $this->authorizeResource(Pengaduan::class, 'pengaduan');
    }

    public function index(Request $request)
    {
        $query = Pengaduan::query()->with(['user', 'kategori', 'dokter']);

        if (! Gate::allows('admin')) {
            $query->where('user_id', $request->user()->id);
        }

        $pengaduan = $query->latest()->paginate(10);

        return view('pengaduan.index', compact('pengaduan'));
    }

    public function create()
    {
        $kategori = KategoriPengaduan::query()->orderBy('name')->get();
        $dokter = Dokter::query()->orderBy('name')->get();

        return view('pengaduan.create', compact('kategori', 'dokter'));
    }

    public function store(Request $request)
    {
        $kategoriModel = KategoriPengaduan::query()->find($request->input('kategori_pengaduan_id'));
        $dokterRequired = ($kategoriModel?->slug === 'dokter');

        $validated = $request->validate([
            'kategori_pengaduan_id' => ['required', 'exists:kategori_pengaduan,id'],
            'dokter_id' => [$dokterRequired ? 'required' : 'nullable', 'exists:dokter,id'],
            'judul' => ['required', 'string', 'max:255'],
            'deskripsi' => ['required', 'string'],
        ]);

        if (! $dokterRequired) {
            $validated['dokter_id'] = null;
        }

        Pengaduan::query()->create([
            'user_id' => $request->user()->id,
            'kategori_pengaduan_id' => $validated['kategori_pengaduan_id'],
            'dokter_id' => $validated['dokter_id'] ?? null,
            'judul' => $validated['judul'],
            'deskripsi' => $validated['deskripsi'],
            'status' => Pengaduan::STATUS_MENUNGGU,
        ]);

        return redirect()->route('pengaduan.index');
    }

    public function show(Pengaduan $pengaduan)
    {
        $pengaduan->load([
            'user',
            'kategori',
            'dokter',
            'logs' => function ($q) {
                $q->with('user')->latest();
            },
        ]);

        return view('pengaduan.show', compact('pengaduan'));
    }

    public function edit(Pengaduan $pengaduan)
    {
        $kategori = KategoriPengaduan::query()->orderBy('name')->get();
        $dokter = Dokter::query()->orderBy('name')->get();

        $statuses = [
            Pengaduan::STATUS_MENUNGGU,
            Pengaduan::STATUS_DITERIMA,
            Pengaduan::STATUS_DIPROSES,
            Pengaduan::STATUS_SELESAI,
            Pengaduan::STATUS_DITOLAK,
        ];

        return view('pengaduan.edit', compact('pengaduan', 'kategori', 'dokter', 'statuses'));
    }

    public function updateStatus(Request $request, Pengaduan $pengaduan)
    {
        if (! Gate::allows('admin')) {
            abort(403);
        }

        $statuses = [
            Pengaduan::STATUS_MENUNGGU,
            Pengaduan::STATUS_DITERIMA,
            Pengaduan::STATUS_DIPROSES,
            Pengaduan::STATUS_SELESAI,
            Pengaduan::STATUS_DITOLAK,
        ];

        $validated = $request->validate([
            'status' => ['required', Rule::in($statuses)],
            'note' => ['nullable', 'string', 'max:2000'],
            'bukti' => ['nullable', 'file', 'max:4096', 'mimes:jpg,jpeg,png,pdf'],
        ]);

        $fromStatus = $pengaduan->status;
        $toStatus = $validated['status'];

        if ($fromStatus === $toStatus) {
            return back();
        }

        if ($toStatus === Pengaduan::STATUS_SELESAI && ! $request->hasFile('bukti')) {
            return back()->withErrors(['bukti' => 'Bukti wajib diupload saat laporan selesai.']);
        }

        $buktiPath = null;
        if ($request->hasFile('bukti')) {
            $buktiPath = $request->file('bukti')->store('pengaduan-bukti', 'public');
        }

        Pengaduan::withoutEvents(function () use ($pengaduan, $request, $toStatus) {
            $pengaduan->update([
                'status' => $toStatus,
                'handled_by' => $request->user()->id,
            ]);
        });

        PengaduanLog::query()->create([
            'pengaduan_id' => $pengaduan->id,
            'user_id' => $request->user()->id,
            'from_status' => $fromStatus,
            'to_status' => $toStatus,
            'note' => ($validated['note'] ?? null) ?: 'Perubahan status',
            'bukti_path' => $buktiPath,
        ]);

        return redirect()->route('pengaduan.show', $pengaduan);
    }

    public function update(Request $request, Pengaduan $pengaduan)
    {
        $statuses = [
            Pengaduan::STATUS_MENUNGGU,
            Pengaduan::STATUS_DITERIMA,
            Pengaduan::STATUS_DIPROSES,
            Pengaduan::STATUS_SELESAI,
            Pengaduan::STATUS_DITOLAK,
        ];

        $kategoriModel = KategoriPengaduan::query()->find($request->input('kategori_pengaduan_id'));
        $dokterRequired = ($kategoriModel?->slug === 'dokter');

        $validated = $request->validate([
            'kategori_pengaduan_id' => ['required', 'exists:kategori_pengaduan,id'],
            'dokter_id' => [$dokterRequired ? 'required' : 'nullable', 'exists:dokter,id'],
            'judul' => ['required', 'string', 'max:255'],
            'deskripsi' => ['required', 'string'],
            'status' => ['nullable', Rule::in($statuses)],
            'note' => ['nullable', 'string', 'max:2000'],
            'bukti' => ['nullable', 'file', 'max:4096', 'mimes:jpg,jpeg,png,pdf'],
        ]);

        if (! $dokterRequired) {
            $validated['dokter_id'] = null;
        }

        $note = $validated['note'] ?? null;
        unset($validated['note']);

        $isAdmin = Gate::allows('admin');
        if (! $isAdmin) {
            unset($validated['status']);
        }

        $fromStatus = $pengaduan->status;
        $toStatus = array_key_exists('status', $validated) ? $validated['status'] : $fromStatus;
        $statusChanged = $isAdmin && ($toStatus !== $fromStatus);

        if ($statusChanged) {
            $validated['handled_by'] = $request->user()->id;
        }

        $buktiPath = null;
        if ($statusChanged && $toStatus === Pengaduan::STATUS_SELESAI && ! $request->hasFile('bukti')) {
            return back()->withErrors(['bukti' => 'Bukti wajib diupload saat laporan selesai.']);
        }

        if ($statusChanged && $request->hasFile('bukti')) {
            $buktiPath = $request->file('bukti')->store('pengaduan-bukti', 'public');
        }

        Pengaduan::withoutEvents(function () use ($pengaduan, $validated) {
            $pengaduan->update($validated);
        });

        if ($statusChanged) {
            PengaduanLog::query()->create([
                'pengaduan_id' => $pengaduan->id,
                'user_id' => $request->user()->id,
                'from_status' => $fromStatus,
                'to_status' => $toStatus,
                'note' => $note ?: 'Perubahan status',
                'bukti_path' => $buktiPath,
            ]);
        }

        return redirect()->route('pengaduan.show', $pengaduan);
    }

    public function destroy(Pengaduan $pengaduan)
    {
        $pengaduan->delete();

        return redirect()->route('pengaduan.index');
    }
}
