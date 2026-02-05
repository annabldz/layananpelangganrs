<?php

namespace App\Http\Controllers;

use App\Models\Dokter;
use App\Models\JadwalDokter;
use Illuminate\Http\Request;

class JadwalDokterController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function index()
    {
        $items = JadwalDokter::query()->with('dokter')->latest()->paginate(10);

        return view('jadwal-dokter.index', compact('items'));
    }

    public function create()
    {
        $dokter = Dokter::query()->orderBy('name')->get();

        return view('jadwal-dokter.create', compact('dokter'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'dokter_id' => ['required', 'exists:dokter,id'],
            'day_of_week' => ['required', 'integer', 'min:0', 'max:6'],
            'start_time' => ['required'],
            'end_time' => ['required'],
            'room' => ['nullable', 'string', 'max:255'],
            'is_active' => ['nullable', 'boolean'],
        ]);

        $validated['is_active'] = $request->boolean('is_active');

        JadwalDokter::query()->create($validated);

        return redirect()->route('jadwal-dokter.index');
    }

    public function edit(JadwalDokter $jadwalDokter)
    {
        $dokter = Dokter::query()->orderBy('name')->get();

        return view('jadwal-dokter.edit', ['item' => $jadwalDokter, 'dokter' => $dokter]);
    }

    public function update(Request $request, JadwalDokter $jadwalDokter)
    {
        $validated = $request->validate([
            'dokter_id' => ['required', 'exists:dokter,id'],
            'day_of_week' => ['required', 'integer', 'min:0', 'max:6'],
            'start_time' => ['required'],
            'end_time' => ['required'],
            'room' => ['nullable', 'string', 'max:255'],
            'is_active' => ['nullable', 'boolean'],
        ]);

        $validated['is_active'] = $request->boolean('is_active');

        $jadwalDokter->update($validated);

        return redirect()->route('jadwal-dokter.index');
    }

    public function destroy(JadwalDokter $jadwalDokter)
    {
        $jadwalDokter->delete();

        return redirect()->route('jadwal-dokter.index');
    }
}
