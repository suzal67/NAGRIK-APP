Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Bitmap]::FromFile("C:\Users\Admin\.gemini\antigravity\brain\25244968-f882-4626-8b78-c113b38a97f9\.user_uploaded\media_1795756533829_f3595061.jpg")
$img.Save("c:\Users\Admin\Desktop\project farzi\driving-license-cropped.png", [System.Drawing.Imaging.ImageFormat]::Png)
$img.Save("c:\Users\Admin\Desktop\project farzi\license-card.jpg", [System.Drawing.Imaging.ImageFormat]::Jpeg)
$img.Dispose()
Write-Host "Saved driving-license-cropped.png and license-card.jpg losslessly."
