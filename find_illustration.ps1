$words = @('alert', 'problem', 'failure', 'empty', 'error', 'system-error', 'warning-sign', 'file-searching', 'lost', 'empty-street', 'search', 'no-results', 'not-found', 'page-not-found', 'browser-error')
$styles = @('amico', 'pana', 'rafiki', 'cuate', 'bro')
foreach ($w in $words) {
    foreach ($s in $styles) {
        try {
            $url = "https://storyset.com/illustration/$w/$s"
            $resp = Invoke-WebRequest -Uri $url -UserAgent "Mozilla/5.0" -TimeoutSec 3 -ErrorAction Stop
            Write-Host "FOUND: $w / $s"
        } catch {}
    }
}
