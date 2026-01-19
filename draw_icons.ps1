Add-Type -AssemblyName System.Drawing

function Draw-Scissors {
    param([int]$size, [string]$outputPath)
    
    $img = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g = [System.Drawing.Graphics]::FromImage($img)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.Clear([System.Drawing.Color]::Transparent)
    
    $orange = [System.Drawing.Color]::FromArgb(255, 245, 124, 0)
    $brush = New-Object System.Drawing.SolidBrush($orange)
    $pen = New-Object System.Drawing.Pen($orange, [Math]::Max(2, $size / 32))
    
    $scale = $size / 128.0
    
    # Left handle (ellipse)
    $g.DrawEllipse($pen, (15 * $scale), (8 * $scale), (30 * $scale), (35 * $scale))
    
    # Right handle (ellipse)  
    $g.DrawEllipse($pen, (83 * $scale), (8 * $scale), (30 * $scale), (35 * $scale))
    
    # Left blade
    $leftBlade = @(
        [System.Drawing.PointF]::new(35 * $scale, 40 * $scale),
        [System.Drawing.PointF]::new(55 * $scale, 70 * $scale),
        [System.Drawing.PointF]::new(25 * $scale, 115 * $scale),
        [System.Drawing.PointF]::new(15 * $scale, 110 * $scale),
        [System.Drawing.PointF]::new(40 * $scale, 68 * $scale),
        [System.Drawing.PointF]::new(25 * $scale, 45 * $scale)
    )
    $g.FillPolygon($brush, $leftBlade)
    
    # Right blade
    $rightBlade = @(
        [System.Drawing.PointF]::new(93 * $scale, 40 * $scale),
        [System.Drawing.PointF]::new(73 * $scale, 70 * $scale),
        [System.Drawing.PointF]::new(103 * $scale, 115 * $scale),
        [System.Drawing.PointF]::new(113 * $scale, 110 * $scale),
        [System.Drawing.PointF]::new(88 * $scale, 68 * $scale),
        [System.Drawing.PointF]::new(103 * $scale, 45 * $scale)
    )
    $g.FillPolygon($brush, $rightBlade)
    
    # Center pivot
    $pivotSize = 8 * $scale
    $g.FillEllipse($brush, (64 - $pivotSize / 2) * $scale, (68 - $pivotSize / 2) * $scale, $pivotSize, $pivotSize)
    
    $g.Dispose()
    $brush.Dispose()
    $pen.Dispose()
    
    $img.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $img.Dispose()
    
    Write-Host "Saved $outputPath"
}

Draw-Scissors -size 128 -outputPath "c:/Users/fabio/Github/RestoreInputCopyPaste/icons/icon128.png"
Draw-Scissors -size 48 -outputPath "c:/Users/fabio/Github/RestoreInputCopyPaste/icons/icon48.png"
Draw-Scissors -size 16 -outputPath "c:/Users/fabio/Github/RestoreInputCopyPaste/icons/icon16.png"

Write-Host "Done! All icons created."
