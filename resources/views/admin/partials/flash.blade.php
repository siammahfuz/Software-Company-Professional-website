@if (session('success'))
    <div class="alert alert-success" role="status">
        <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
        <div>{{ session('success') }}</div>
        <button type="button" class="btn-close" data-dismiss-alert aria-label="Dismiss"></button>
    </div>
@endif

@if (session('error'))
    <div class="alert alert-danger" role="alert">
        <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
        <div>{{ session('error') }}</div>
        <button type="button" class="btn-close" data-dismiss-alert aria-label="Dismiss"></button>
    </div>
@endif

@if (session('status'))
    <div class="alert alert-info" role="status">
        <i class="bi bi-info-circle-fill" aria-hidden="true"></i>
        <div>{{ session('status') }}</div>
        <button type="button" class="btn-close" data-dismiss-alert aria-label="Dismiss"></button>
    </div>
@endif

@if ($errors->any())
    <div class="alert alert-danger" role="alert">
        <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
        <div>
            <strong>Please correct the following:</strong>
            <ul class="mb-0 mt-1 ps-3">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
        <button type="button" class="btn-close" data-dismiss-alert aria-label="Dismiss"></button>
    </div>
@endif
