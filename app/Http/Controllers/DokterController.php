<?php

namespace App\Http\Controllers;

use App\Models\Dokter;
use App\Models\Spesialis;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class DokterController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function index()
    {
        $items = Dokter::query()->with('spesialis')->latest()->paginate(10);

        return view('dokter.index', compact('items'));
    }

    public function create()
    {
        $spesialis = Spesialis::query()->orderBy('name')->get();

        return view('dokter.create', compact('spesialis'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'spesialis_id' => ['required', 'exists:spesialis,id'],
            'name' => ['required', 'string', 'max:255'],
            'sip' => ['nullable', 'string', 'max:255'],
            'phone' => ['nullable', 'string', 'max:50'],
            'photo_path' => ['nullable', 'string', 'max:255'],
        ]);

        Dokter::query()->create($validated);

        return redirect()->route('dokter.index');
    }

    public function edit(Dokter $dokter)
    {
        $spesialis = Spesialis::query()->orderBy('name')->get();

        return view('dokter.edit', compact('dokter', 'spesialis'));
    }

    public function update(Request $request, Dokter $dokter)
    {
        $validated = $request->validate([
            'spesialis_id' => ['required', 'exists:spesialis,id'],
            'name' => ['required', 'string', 'max:255'],
            'sip' => ['nullable', 'string', 'max:255'],
            'phone' => ['nullable', 'string', 'max:50'],
            'photo_path' => ['nullable', 'string', 'max:255'],
        ]);

        $dokter->update($validated);

        return redirect()->route('dokter.index');
    }

    public function destroy(Dokter $dokter)
    {
        $dokter->delete();

        return redirect()->route('dokter.index');
    }
}
