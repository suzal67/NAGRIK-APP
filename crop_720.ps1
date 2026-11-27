Add-Type -AssemblyName System.Drawing
$b = [System.Drawing.Bitmap]::FromFile("c:\Users\Admin\Desktop\project farzi\license-720.png")
# Region in 720: x = 250*720/1024 ~ 175, y = 150*720/1024 ~ 105, w = 450*720/1024 ~ 316, h = 280*720/1024 ~ 196
$rect = New-Object System.Drawing.Rectangle(175, 105, 316, 196)
$crop = $b.Clone($rect, $b.PixelFormat)
$crop.Save("c:\Users\Admin\Desktop\project farzi\text_crop_720.png")
$b.Dispose()
$crop.Dispose()
Write-Host "Cropped text region of 720."
