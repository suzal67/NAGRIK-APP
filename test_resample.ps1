Add-Type -AssemblyName System.Drawing

$src = [System.Drawing.Bitmap]::FromFile("C:\Users\Admin\.gemini\antigravity\brain\25244968-f882-4626-8b78-c113b38a97f9\.user_uploaded\media_1795756533829_f3595061.jpg")

# Let's save a copy with HighQualityBicubic and sharpen
# Mobile screen width in CSS is ~360px, so @2x retina is 720px width, height = 720 * (633/1024) = 445px
$newW = 720
$newH = [int]($src.Height * ($newW / $src.Width))
$dest = New-Object System.Drawing.Bitmap($newW, $newH, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($dest)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
$g.DrawImage($src, 0, 0, $newW, $newH)
$g.Dispose()

$dest.Save("c:\Users\Admin\Desktop\project farzi\license-720.png", [System.Drawing.Imaging.ImageFormat]::Png)
$dest.Dispose()
$src.Dispose()
Write-Host "Created license-720.png"
