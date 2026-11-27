$keywords = @(
    'warning', 'error', 'alert', 'no-data', 'not-found', 'empty', 'problem', 'failure',
    'oops', 'caution', 'bug', 'system-error', 'page-not-found', '404', '404-error',
    'computer-troubleshooting', 'cancel', 'cross', 'danger', 'stop', 'attention',
    'traffic-fine', 'fine', 'penalty', 'law', 'police', 'investigation', 'search'
)
foreach ($kw in $keywords) {
    try {
        $url = "https://storyset.com/illustration/$kw/rafiki"
        $html = (Invoke-WebRequest -Uri $url -UserAgent "Mozilla/5.0" -TimeoutSec 3 -ErrorAction Stop).Content
        if ($html -match 'content="([^"]+)" name="og:image"' -or $html -match 'name="og:image" content="([^"]+)"') {
            Write-Host "$kw : $($matches[1])"
        }
    } catch {}
}
