@extends('layouts.app')

@section('content')
    <section class="error-page">
        <div class="container">
            <div class="error-code">403</div>
            <h1>You do not have access to this area.</h1>
            <p>Your account does not have permission to view this page. If you believe this is a mistake, contact a site administrator.</p>
            <div class="d-flex flex-wrap gap-3 justify-content-center">
                <a class="btn btn-brand" href="{{ route('home') }}">Back to home <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                <a class="btn btn-outline-brand" href="{{ route('contact') }}">Contact us</a>
            </div>
        </div>
    </section>
@endsection
