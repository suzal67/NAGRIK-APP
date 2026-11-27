$styles = @('cuate', 'amico', 'pana', 'rafiki', 'bro')
foreach ($s in $styles) {
    try {
        $html = (Invoke-WebRequest -Uri "https://storyset.com/illustration/no-data/$s" -UserAgent "Mozilla/5.0").Content
        if ($html -match 'property="og:image" content="([^"]+)"' -or $html -match 'content="([^"]+)" name="og:image"' -or $html -match 'name="og:image" content="([^"]+)"') {
            Write-Host "$s : $($matches[1])"
        }
    } catch {
        Write-Host "$s : error $_"
    }
}
