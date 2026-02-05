<?php

namespace App\Http\Controllers;

use App\Models\ApresiasiDokter;
use App\Models\Dokter;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class ApresiasiDokterController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth');
    }

    public function index(Request $request)
    {
        $query = ApresiasiDokter::query()->with(['user', 'dokter']);

        if (! Gate::allows('admin')) {
            $query->where('user_id', $request->user()->id);
        }

        $items = $query->latest()->paginate(10);

        return view('apresiasi-dokter.index', compact('items'));
    }

    public function create(Request $request)
    {
        if (! Gate::allows('pasien')) {
            abort(403);
        }

        $dokter = Dokter::query()->orderBy('name')->get();

        return view('apresiasi-dokter.create', compact('dokter'));
    }

    public function store(Request $request)
    {
        if (! Gate::allows('pasien')) {
            abort(403);
        }

        $validated = $request->validate([
            'dokter_id' => ['required', 'exists:dokter,id'],
            'rating' => ['required', 'integer', 'min:1', 'max:5'],
            'comment' => ['nullable', 'string'],
        ]);

        ApresiasiDokter::query()->create([
            'user_id' => $request->user()->id,
            'dokter_id' => $validated['dokter_id'],
            'pengaduan_id' => null,
            'rating' => $validated['rating'],
            'comment' => $validated['comment'] ?? null,
        ]);

        return redirect()->route('apresiasi-dokter.index');
    }

    public function destroy(Request $request, ApresiasiDokter $apresiasi_dokter)
    {
        $isAdmin = Gate::allows('admin');

        if (! $isAdmin && $apresiasi_dokter->user_id !== $request->user()->id) {
            abort(403);
        }

        $apresiasi_dokter->delete();

        return redirect()->route('apresiasi-dokter.index');
    }
}
