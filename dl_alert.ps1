foreach ($s in @('amico','pana','rafiki','cuate')) {
    $html = (Invoke-WebRequest -Uri "https://storyset.com/illustration/alert/$s" -UserAgent "Mozilla/5.0").Content
    if ($html -match 'content="([^"]+)" name="og:image"' -or $html -match 'name="og:image" content="([^"]+)"') {
        Write-Host "$s : $($matches[1])"
        Invoke-WebRequest -Uri $matches[1] -UserAgent "Mozilla/5.0" -OutFile "c:\Users\Admin\Desktop\project farzi\alert-$s.png"
    }
}
