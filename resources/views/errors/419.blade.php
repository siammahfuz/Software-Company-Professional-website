@extends('layouts.app')

@section('content')
    <section class="error-page">
        <div class="container">
            <div class="error-code">419</div>
            <h1>Your session has expired.</h1>
            <p>For your security, the page timed out. Please go back, refresh the page and try again.</p>
            <div class="d-flex flex-wrap gap-3 justify-content-center">
                <a class="btn btn-brand" href="{{ url()->previous() }}">Go back <i class="bi bi-arrow-left" aria-hidden="true"></i></a>
                <a class="btn btn-outline-brand" href="{{ route('home') }}">Return home</a>
            </div>
        </div>
    </section>
@endsection
