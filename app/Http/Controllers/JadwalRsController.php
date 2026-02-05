<?php

namespace App\Http\Controllers;

use App\Models\JadwalRs;
use Illuminate\Http\Request;

class JadwalRsController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function index()
    {
        $items = JadwalRs::query()->latest()->paginate(10);

        return view('jadwal-rs.index', compact('items'));
    }

    public function create()
    {
        return view('jadwal-rs.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'day_of_week' => ['required', 'integer', 'min:0', 'max:6'],
            'open_time' => ['required'],
            'close_time' => ['required'],
            'note' => ['nullable', 'string', 'max:255'],
            'is_active' => ['nullable', 'boolean'],
        ]);

        $validated['is_active'] = $request->boolean('is_active');

        JadwalRs::query()->create($validated);

        return redirect()->route('jadwal-rs.index');
    }

    public function edit(JadwalRs $jadwalRs)
    {
        return view('jadwal-rs.edit', ['item' => $jadwalRs]);
    }

    public function update(Request $request, JadwalRs $jadwalRs)
    {
        $validated = $request->validate([
            'day_of_week' => ['required', 'integer', 'min:0', 'max:6'],
            'open_time' => ['required'],
            'close_time' => ['required'],
            'note' => ['nullable', 'string', 'max:255'],
            'is_active' => ['nullable', 'boolean'],
        ]);

        $validated['is_active'] = $request->boolean('is_active');

        $jadwalRs->update($validated);

        return redirect()->route('jadwal-rs.index');
    }

    public function destroy(JadwalRs $jadwalRs)
    {
        $jadwalRs->delete();

        return redirect()->route('jadwal-rs.index');
    }
}
