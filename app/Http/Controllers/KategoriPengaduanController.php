<?php

namespace App\Http\Controllers;

use App\Models\KategoriPengaduan;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class KategoriPengaduanController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function index()
    {
        $items = KategoriPengaduan::query()->latest()->paginate(10);

        return view('kategori-pengaduan.index', compact('items'));
    }

    public function create()
    {
        return view('kategori-pengaduan.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('kategori_pengaduan', 'name')],
        ]);

        $slug = Str::slug($validated['name']);

        $slugExists = KategoriPengaduan::query()->where('slug', $slug)->exists();
        if ($slugExists) {
            return back()
                ->withErrors(['name' => 'Nama kategori menghasilkan slug yang sudah digunakan. Gunakan nama lain.'])
                ->onlyInput('name');
        }

        KategoriPengaduan::query()->create([
            'name' => $validated['name'],
            'slug' => $slug,
        ]);

        return redirect()->route('kategori-pengaduan.index');
    }

    public function edit(KategoriPengaduan $kategori_pengaduan)
    {
        return view('kategori-pengaduan.edit', ['item' => $kategori_pengaduan]);
    }

    public function update(Request $request, KategoriPengaduan $kategori_pengaduan)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', Rule::unique('kategori_pengaduan', 'name')->ignore($kategori_pengaduan->id)],
        ]);

        $slug = Str::slug($validated['name']);
        $slugExists = KategoriPengaduan::query()
            ->where('slug', $slug)
            ->where('id', '!=', $kategori_pengaduan->id)
            ->exists();
        if ($slugExists) {
            return back()
                ->withErrors(['name' => 'Nama kategori menghasilkan slug yang sudah digunakan. Gunakan nama lain.'])
                ->onlyInput('name');
        }

        $kategori_pengaduan->update([
            'name' => $validated['name'],
            'slug' => $slug,
        ]);

        return redirect()->route('kategori-pengaduan.index');
    }

    public function destroy(KategoriPengaduan $kategori_pengaduan)
    {
        $kategori_pengaduan->delete();

        return redirect()->route('kategori-pengaduan.index');
    }
}
