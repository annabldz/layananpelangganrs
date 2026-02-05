@extends('layouts.app')

@section('title', 'Sign Up')

@section('content')

<!-- Inner Banner -->
<div class="inner-banner inner-bg6">
    <div class="container">
        <div class="inner-title text-center">
            <h3>Sign Up</h3>
            <ul>
                <li><a href="{{ url('/') }}">Home</a></li>
                <li><i class='bx bxs-chevrons-right'></i></li>
                <li>Sign Up</li>
            </ul>
        </div>
    </div>
</div>
<!-- Inner Banner End -->

<section class="sign-up-area ptb-100">
    <div class="container">
        <div class="section-title text-center">
            <span>Sign Up</span>
            <h2>Create An Account!</h2>
        </div>

        <div class="contact-wrap-form log-in-width">

            {{-- ERROR VALIDASI --}}
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            {{-- SUCCESS --}}
            @if (session('success'))
                <div class="alert alert-success">
                    {{ session('success') }}
                </div>
            @endif

            <form method="POST" action="{{ route('register.post') }}">
                @csrf

                <div class="row">



                    <!-- Nama Lengkap -->
                    <div class="col-12">
                        <div class="form-group">
                            <input 
                                class="form-control @error('name') is-invalid @enderror"
                                type="text"
                                name="name"
                                value="{{ old('name') }}"
                                placeholder="Nama Lengkap"
                                required
                            >
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="col-12">
                        <div class="form-group">
                            <input 
                                class="form-control @error('email') is-invalid @enderror"
                                type="email"
                                name="email"
                                value="{{ old('email') }}"
                                placeholder="Email"
                                required
                            >
                        </div>
                    </div>



                    <!-- Password -->
                    <div class="col-12">
                        <div class="form-group">
                            <input 
                                class="form-control @error('password') is-invalid @enderror"
                                type="password"
                                name="password"
                                placeholder="Password"
                                required
                            >
                        </div>
                    </div>

                    <!-- Konfirmasi Password -->
                    <div class="col-12">
                        <div class="form-group">
                            <input 
                                class="form-control"
                                type="password"
                                name="password_confirmation"
                                placeholder="Confirm Password"
                                required
                            >
                        </div>
                    </div>

                    <!-- Rombel -->
                    <div class="col-12">
                        <div class="form-group">
                            <input class="form-control" type="text" value="Pasien" disabled>
                        </div>
                    </div>

                    <!-- Submit -->
                    <div class="col-12 text-center">
                        <button class="default-btn btn-two" type="submit">
                            Sign Up
                        </button>
                    </div>

                    <div class="col-12">
                        <p class="account-desc">
                            Already have an account?
                            <a href="{{ route('login') }}">Sign In</a>
                        </p>
                    </div>

                </div>
            </form>
        </div>
    </div>
</section>

@endsection
