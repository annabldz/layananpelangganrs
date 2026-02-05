@extends('layouts.app')

@section('title', 'Edit Menu')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Edit Menu</h3>
        </div>

        <div class="col-12">
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <form method="POST" action="{{ route('menus.update', $menu) }}">
                @csrf
                @method('PUT')

                <div class="mb-3">
                    <label class="form-label">Parent (opsional)</label>
                    <select name="parent_id" class="form-control">
                        <option value="">-</option>
                        @foreach($parents as $p)
                            <option value="{{ $p->id }}" {{ old('parent_id', $menu->parent_id) == $p->id ? 'selected' : '' }}>{{ $p->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nama</label>
                    <input type="text" name="name" class="form-control" value="{{ old('name', $menu->name) }}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Slug (opsional)</label>
                    <input type="text" name="slug" class="form-control" value="{{ old('slug', $menu->slug) }}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Route Name (opsional)</label>
                    <input type="text" name="route_name" class="form-control" value="{{ old('route_name', $menu->route_name) }}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Icon (opsional)</label>
                    <input type="text" name="icon" class="form-control" value="{{ old('icon', $menu->icon) }}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Urutan</label>
                    <input type="number" name="sort_order" class="form-control" value="{{ old('sort_order', $menu->sort_order) }}" min="0" required>
                </div>

                <div class="form-check mb-3">
                    <input class="form-check-input" type="checkbox" value="1" id="is_active" name="is_active" {{ old('is_active', $menu->is_active) ? 'checked' : '' }}>
                    <label class="form-check-label" for="is_active">Aktif</label>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Update</button>
                    <a href="{{ route('menus.index') }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
