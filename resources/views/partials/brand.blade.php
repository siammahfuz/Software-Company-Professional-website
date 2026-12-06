@php
    $brandName = company_name();
    $brandWords = preg_split('/\s+/', trim($brandName)) ?: [];
    $defaultSub = count($brandWords) > 1 ? array_pop($brandWords) : '';
    $brandSub = $sub ?? $defaultSub;
    $brandMain = count($brandWords) ? implode(' ', $brandWords) : $brandName;
    $brandMark = $mark ?? setting('logo', 'assets/images/brand/logo-mark.png');
    $brandVariant = $variant ?? 'dark';
@endphp

<span class="brand-lockup brand-lockup-{{ $brandVariant }}">
    <img class="brand-mark" src="{{ asset($brandMark) }}" alt="{{ $brandName }} logo" width="46" height="46">
    <span class="brand-type">
        <span class="brand-name">{{ $brandMain }}</span>
        @if ($brandSub !== '')
            <span class="brand-sub">{{ $brandSub }}</span>
        @endif
    </span>
</span>
