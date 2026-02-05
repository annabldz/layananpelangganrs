@extends('layouts.app')

@section('title', 'Dashboard')

@section('content')
<div class="pagetitle">
  <h1>Dashboard</h1>
  <nav>
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="{{ url('/') }}">Home</a></li>
      <li class="breadcrumb-item active">Dashboard</li>
    </ol>
  </nav>
</div><!-- End Page Title -->

<section class="section dashboard">
  <div class="row">

    <!-- Left side columns -->
    <div class="col-lg-8">
      <div class="row">

        @php
            $isSuperadmin = ($levelSlug ?? null) === 'superadmin';

            $cards = [];

            if ($isSuperadmin) {
                $cards[] = [
                    'icon' => 'bi bi-people',
                    'value' => $stats['users_total'] ?? 0,
                    'label' => 'Total Users',
                    'color' => 'success',
                ];
                $cards[] = [
                    'icon' => 'bi bi-shield-check',
                    'value' => $stats['levels_total'] ?? 0,
                    'label' => 'Total Levels',
                    'color' => 'info',
                ];
                $cards[] = [
                    'icon' => 'bi bi-list',
                    'value' => $stats['menus_total'] ?? 0,
                    'label' => 'Total Menus',
                    'color' => 'warning',
                ];
            }

            $cards[] = [
                'icon' => 'bi bi-chat-dots',
                'value' => $stats['pengaduan_total'] ?? 0,
                'label' => 'Total Pengaduan',
                'color' => 'primary',
            ];
            $cards[] = [
                'icon' => 'bi bi-star',
                'value' => $stats['apresiasi_total'] ?? 0,
                'label' => 'Total Apresiasi Dokter',
                'color' => 'secondary',
            ];
        @endphp

        @foreach($cards as $card)
        <!-- Sales Card -->
        <div class="col-xxl-4 col-md-6">
          <div class="card info-card {{ $card['color'] }}-card">

            <div class="card-body">
              <h5 class="card-title">{{ $card['label'] }}</h5>

              <div class="d-flex align-items-center">
                <div class="card-icon rounded-circle d-flex align-items-center justify-content-center">
                  <i class="{{ $card['icon'] }}"></i>
                </div>
                <div class="ps-3">
                  <h6>{{ $card['value'] }}</h6>
                  <span class="text-muted small pt-2 ps-1">Total</span>
                </div>
              </div>
            </div>

          </div>
        </div><!-- End Sales Card -->
        @endforeach

        <!-- Reports -->
        <div class="col-12">
          <div class="card">

            <div class="card-body">
              <h5 class="card-title">Ringkasan Status Pengaduan</h5>

              <div class="row">
                @foreach(($pengaduanStatusCounts ?? []) as $status => $count)
                <div class="col-lg-3 col-md-6">
                  <div class="card">
                    <div class="card-body">
                      <h5 class="card-title">{{ $status }}</h5>
                      <div class="d-flex align-items-center">
                        <div class="card-icon rounded-circle d-flex align-items-center justify-content-center">
                          <i class="bi bi-bar-chart"></i>
                        </div>
                        <div class="ps-3">
                          <h6>{{ $count }}</h6>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                @endforeach
              </div>

            </div>

          </div>
        </div><!-- End Reports -->

      </div>
    </div><!-- End Left side columns -->

    <!-- Right side columns -->
    <div class="col-lg-4">

      <!-- Recent Activity -->
      <div class="card">
        <div class="card-body">
          <h5 class="card-title">Welcome <span>| {{ auth()->user()->name }}</span></h5>

          <div class="activity">
            <div class="activity-item d-flex">
              <div class="activite-label">Role</div>
              <i class='bi bi-circle-fill activity-badge text-success align-self-start'></i>
              <div class="activity-content">
                {{ $levelSlug ?? '-' }}
              </div>
            </div><!-- End activity item-->
          </div>

        </div>
      </div><!-- End Recent Activity -->

    </div><!-- End Right side columns -->

  </div>
</section>
@endsection
