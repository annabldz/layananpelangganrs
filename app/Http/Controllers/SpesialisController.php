<?php

namespace App\Http\Controllers;

use App\Models\Spesialis;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class SpesialisController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function index()
    {
        $items = Spesialis::query()->latest()->paginate(10);

        return view('spesialis.index', compact('items'));
    }

    public function create()
    {
        return view('spesialis.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('spesialis', 'name')],
        ]);

        Spesialis::query()->create([
            'name' => $validated['name'],
            'slug' => Str::slug($validated['name']),
        ]);

        return redirect()->route('spesialis.index');
    }

    public function edit(Spesialis $spesialis)
    {
        return view('spesialis.edit', ['item' => $spesialis]);
    }

    public function update(Request $request, Spesialis $spesialis)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('spesialis', 'name')->ignore($spesialis->id)],
        ]);

        $spesialis->update([
            'name' => $validated['name'],
            'slug' => Str::slug($validated['name']),
        ]);

        return redirect()->route('spesialis.index');
    }

    public function destroy(Spesialis $spesialis)
    {
        $spesialis->delete();

        return redirect()->route('spesialis.index');
    }
}
