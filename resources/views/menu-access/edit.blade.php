@extends('layouts.app')

@section('title', 'Hak Akses Menu')

@section('content')
@php
    $permFor = function (int $menuId, string $key) use ($permissions): bool {
        return (bool)($permissions[$menuId][$key] ?? false);
    };

    $byParent = $menus->groupBy('parent_id');

    $renderMenuRows = function ($parentId, $level = 0) use (&$renderMenuRows, $byParent, $permFor) {
        $children = $byParent->get($parentId, collect());
        foreach ($children as $menu) {
            $indent = str_repeat('— ', $level);
            echo '<tr>';
            echo '<td>'.e($indent.$menu->name).'</td>';
            echo '<td>'.e($menu->slug).'</td>';
            echo '<td class="text-center"><input type="checkbox" name="permissions['.$menu->id.'][can_view]" '.($permFor($menu->id,'can_view')?'checked':'').'></td>';
            echo '<td class="text-center"><input type="checkbox" name="permissions['.$menu->id.'][can_create]" '.($permFor($menu->id,'can_create')?'checked':'').'></td>';
            echo '<td class="text-center"><input type="checkbox" name="permissions['.$menu->id.'][can_update]" '.($permFor($menu->id,'can_update')?'checked':'').'></td>';
            echo '<td class="text-center"><input type="checkbox" name="permissions['.$menu->id.'][can_delete]" '.($permFor($menu->id,'can_delete')?'checked':'').'></td>';
            echo '</tr>';
            $renderMenuRows($menu->id, $level + 1);
        }
    };
@endphp

<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Hak Akses Menu</h3>
        </div>

        <div class="col-12 mt-3">
            <form method="GET" action="{{ route('menu-access.edit') }}" class="row g-2">
                <div class="col-md-6">
                    <select name="level_id" class="form-control" required>
                        <option value="">Pilih Level</option>
                        @foreach($levels as $lvl)
                            <option value="{{ $lvl->id }}" {{ (string)request('level_id') === (string)$lvl->id ? 'selected' : '' }}>{{ $lvl->name }} ({{ $lvl->slug }})</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-6">
                    <button type="submit" class="btn btn-primary">Pilih</button>
                </div>
            </form>
        </div>

        @if($selectedLevel)
            <div class="col-12 mt-4">
                <form method="POST" action="{{ route('menu-access.update') }}">
                    @csrf
                    <input type="hidden" name="level_id" value="{{ $selectedLevel->id }}">

                    <div class="table-responsive">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Menu</th>
                                    <th>Slug</th>
                                    <th class="text-center">View</th>
                                    <th class="text-center">Create</th>
                                    <th class="text-center">Update</th>
                                    <th class="text-center">Delete</th>
                                </tr>
                            </thead>
                            <tbody>
                                {!! $renderMenuRows(null, 0) !!}
                            </tbody>
                        </table>
                    </div>

                    <button type="submit" class="btn btn-primary">Simpan Hak Akses</button>
                </form>
            </div>
        @endif
    </div>
</div>
@endsection
