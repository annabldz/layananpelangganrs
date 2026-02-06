<!-- @extends('layouts.app') -->

@section('title', 'Register')

@section('content')
<main>
    <div class="container">

        <section class="section register min-vh-100 d-flex flex-column align-items-center justify-content-center py-4">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-4 col-md-6 d-flex flex-column align-items-center justify-content-center">

                        <!-- Logo -->
                        <div class="d-flex justify-content-center py-4">
                            <a href="{{ url('/') }}" class="logo d-flex align-items-center w-auto">
                                <img src="{{ asset('assets/img/logo.png') }}" alt="">
                                <span class="d-none d-lg-block">NiceAdmin</span>
                            </a>
                        </div>

                        <div class="card mb-3">
                            <div class="card-body">

                                <div class="pt-4 pb-2">
                                    <h5 class="card-title text-center pb-0 fs-4">
                                        Create an Account
                                    </h5>
                                    <p class="text-center small">
                                        Enter your personal details to create account
                                    </p>
                                </div>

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

                                <form method="POST"
                                      action="{{ route('register.post') }}"
                                      class="row g-3 needs-validation"
                                      novalidate>
                                    @csrf

                                    <!-- Name -->
                                    <div class="col-12">
                                        <label class="form-label">Your Name</label>
                                        <input type="text"
                                               name="name"
                                               class="form-control @error('name') is-invalid @enderror"
                                               value="{{ old('name') }}"
                                               required>
                                    </div>

                                    <!-- Email -->
                                    <div class="col-12">
                                        <label class="form-label">Your Email</label>
                                        <input type="email"
                                               name="email"
                                               class="form-control @error('email') is-invalid @enderror"
                                               value="{{ old('email') }}"
                                               required>
                                    </div>

                                    <!-- Username (optional kalau backend belum ada) -->
                                    <div class="col-12">
                                        <label class="form-label">Username</label>
                                        <div class="input-group">
                                            <span class="input-group-text">@</span>
                                            <input type="text"
                                                   name="username"
                                                   class="form-control"
                                                   value="{{ old('username') }}">
                                        </div>
                                    </div>

                                    <!-- Password -->
                                    <div class="col-12">
                                        <label class="form-label">Password</label>
                                        <input type="password"
                                               name="password"
                                               class="form-control @error('password') is-invalid @enderror"
                                               required>
                                    </div>

                                    <!-- Confirm Password -->
                                    <div class="col-12">
                                        <label class="form-label">Confirm Password</label>
                                        <input type="password"
                                               name="password_confirmation"
                                               class="form-control"
                                               required>
                                    </div>

                                    <!-- Role -->
                                    <div class="col-12">
                                        <label class="form-label">Role</label>
                                        <input type="text"
                                               class="form-control"
                                               value="Pasien"
                                               disabled>
                                    </div>

                                    <!-- Terms -->
                                    <div class="col-12">
                                        <div class="form-check">
                                            <input class="form-check-input"
                                                   type="checkbox"
                                                   required>
                                            <label class="form-check-label">
                                                I agree and accept the
                                                <a href="#">terms and conditions</a>
                                            </label>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <button class="btn btn-primary w-100" type="submit">
                                            Create Account
                                        </button>
                                    </div>

                                    <div class="col-12">
                                        <p class="small mb-0">
                                            Already have an account?
                                            <a href="{{ route('login') }}">Log in</a>
                                        </p>
                                    </div>

                                </form>

                            </div>
                        </div>

                        <div class="credits">
                            Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
                        </div>

                    </div>
                </div>
            </div>
        </section>

    </div>
</main>
@endsection
