<?php

namespace App\Http\Controllers;

use App\Models\Level;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class LevelController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin']);
    }

    public function index()
    {
        $items = Level::query()->latest()->paginate(10);

        return view('levels.index', compact('items'));
    }

    public function create()
    {
        return view('levels.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('levels', 'name')],
            'slug' => ['nullable', 'string', 'max:255', Rule::unique('levels', 'slug')],
            'description' => ['nullable', 'string'],
        ]);

        $slug = $validated['slug'] ?? Str::slug($validated['name']);

        if (Level::query()->where('slug', $slug)->exists()) {
            return back()->withErrors(['slug' => 'Slug sudah digunakan.'])->onlyInput('name', 'slug', 'description');
        }

        Level::query()->create([
            'name' => $validated['name'],
            'slug' => $slug,
            'description' => $validated['description'] ?? null,
        ]);

        return redirect()->route('levels.index');
    }

    public function edit(Level $level)
    {
        return view('levels.edit', compact('level'));
    }

    public function update(Request $request, Level $level)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('levels', 'name')->ignore($level->id)],
            'slug' => ['nullable', 'string', 'max:255', Rule::unique('levels', 'slug')->ignore($level->id)],
            'description' => ['nullable', 'string'],
        ]);

        $slug = $validated['slug'] ?? Str::slug($validated['name']);

        $slugExists = Level::query()->where('slug', $slug)->where('id', '!=', $level->id)->exists();
        if ($slugExists) {
            return back()->withErrors(['slug' => 'Slug sudah digunakan.'])->onlyInput('name', 'slug', 'description');
        }

        $level->update([
            'name' => $validated['name'],
            'slug' => $slug,
            'description' => $validated['description'] ?? null,
        ]);

        return redirect()->route('levels.index');
    }

    public function destroy(Level $level)
    {
        $level->delete();

        return redirect()->route('levels.index');
    }
}
