Add-Type -AssemblyName System.Drawing
$files = @(
    'C:\Users\Admin\.gemini\antigravity\brain\25244968-f882-4626-8b78-c113b38a97f9\.user_uploaded\media_1795756533829_f3595061.jpg',
    'C:\Users\Admin\.gemini\antigravity\brain\25244968-f882-4626-8b78-c113b38a97f9\.user_uploaded\media_1795756794822_54d3e166.jpg',
    'c:\Users\Admin\Desktop\project farzi\license-card.jpg',
    'c:\Users\Admin\Desktop\project farzi\driving-license-cropped.png'
)
foreach ($f in $files) {
    if (Test-Path $f) {
        $b = [System.Drawing.Bitmap]::FromFile($f)
        Write-Host "$f => $($b.Width) x $($b.Height)"
        $b.Dispose()
    }
}
