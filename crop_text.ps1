Add-Type -AssemblyName System.Drawing
$b = [System.Drawing.Bitmap]::FromFile("C:\Users\Admin\.gemini\antigravity\brain\25244968-f882-4626-8b78-c113b38a97f9\.user_uploaded\media_1795756533829_f3595061.jpg")
$rect = New-Object System.Drawing.Rectangle(250, 150, 450, 280)
$crop = $b.Clone($rect, $b.PixelFormat)
$crop.Save("c:\Users\Admin\Desktop\project farzi\text_crop.png")
$b.Dispose()
$crop.Dispose()
Write-Host "Cropped text region."
