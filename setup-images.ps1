# Portfolio Image Setup Script
# This script helps you add images to your portfolio

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Portfolio Image Setup Helper" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

$portfolioPath = "c:\Users\ayaan\Desktop\ams portfolio"
$imagesPath = "$portfolioPath\images"

# Check if images folder exists
if (-not (Test-Path $imagesPath)) {
    Write-Host "Creating images folder..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $imagesPath -Force | Out-Null
    Write-Host "✓ Images folder created!" -ForegroundColor Green
} else {
    Write-Host "✓ Images folder exists!" -ForegroundColor Green
}

Write-Host ""
Write-Host "Current images in folder:" -ForegroundColor Cyan
$existingImages = Get-ChildItem $imagesPath -Filter *.* | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|gif|webp)$' }

if ($existingImages.Count -eq 0) {
    Write-Host "  No images found yet." -ForegroundColor Yellow
} else {
    foreach ($img in $existingImages) {
        Write-Host "  ✓ $($img.Name)" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "What would you like to do?" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host "1. Copy images from Downloads folder"
Write-Host "2. Copy images from Desktop"
Write-Host "3. Copy images from a custom location"
Write-Host "4. Open images folder in Explorer"
Write-Host "5. Check image sizes and optimization"
Write-Host "6. Exit"
Write-Host ""

$choice = Read-Host "Enter your choice (1-6)"

switch ($choice) {
    "1" {
        $sourcePath = "$env:USERPROFILE\Downloads"
        Write-Host ""
        Write-Host "Looking for images in Downloads..." -ForegroundColor Yellow
        $images = Get-ChildItem $sourcePath -Filter *.* | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|gif)$' }
        
        if ($images.Count -eq 0) {
            Write-Host "No images found in Downloads folder." -ForegroundColor Red
        } else {
            Write-Host "Found $($images.Count) images:" -ForegroundColor Green
            foreach ($img in $images) {
                Write-Host "  - $($img.Name)"
            }
            Write-Host ""
            $confirm = Read-Host "Copy all these images to portfolio? (y/n)"
            if ($confirm -eq "y") {
                Copy-Item "$sourcePath\*.jpg" -Destination $imagesPath -ErrorAction SilentlyContinue
                Copy-Item "$sourcePath\*.jpeg" -Destination $imagesPath -ErrorAction SilentlyContinue
                Copy-Item "$sourcePath\*.png" -Destination $imagesPath -ErrorAction SilentlyContinue
                Write-Host "✓ Images copied successfully!" -ForegroundColor Green
            }
        }
    }
    
    "2" {
        $sourcePath = "$env:USERPROFILE\Desktop"
        Write-Host ""
        Write-Host "Looking for images on Desktop..." -ForegroundColor Yellow
        $images = Get-ChildItem $sourcePath -Filter *.* | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|gif)$' }
        
        if ($images.Count -eq 0) {
            Write-Host "No images found on Desktop." -ForegroundColor Red
        } else {
            Write-Host "Found $($images.Count) images:" -ForegroundColor Green
            foreach ($img in $images) {
                Write-Host "  - $($img.Name)"
            }
            Write-Host ""
            $confirm = Read-Host "Copy all these images to portfolio? (y/n)"
            if ($confirm -eq "y") {
                Copy-Item "$sourcePath\*.jpg" -Destination $imagesPath -ErrorAction SilentlyContinue
                Copy-Item "$sourcePath\*.jpeg" -Destination $imagesPath -ErrorAction SilentlyContinue
                Copy-Item "$sourcePath\*.png" -Destination $imagesPath -ErrorAction SilentlyContinue
                Write-Host "✓ Images copied successfully!" -ForegroundColor Green
            }
        }
    }
    
    "3" {
        Write-Host ""
        $customPath = Read-Host "Enter the full path to your images folder"
        if (Test-Path $customPath) {
            $images = Get-ChildItem $customPath -Filter *.* | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|gif)$' }
            
            if ($images.Count -eq 0) {
                Write-Host "No images found in that folder." -ForegroundColor Red
            } else {
                Write-Host "Found $($images.Count) images:" -ForegroundColor Green
                foreach ($img in $images) {
                    Write-Host "  - $($img.Name)"
                }
                Write-Host ""
                $confirm = Read-Host "Copy all these images to portfolio? (y/n)"
                if ($confirm -eq "y") {
                    Copy-Item "$customPath\*.jpg" -Destination $imagesPath -ErrorAction SilentlyContinue
                    Copy-Item "$customPath\*.jpeg" -Destination $imagesPath -ErrorAction SilentlyContinue
                    Copy-Item "$customPath\*.png" -Destination $imagesPath -ErrorAction SilentlyContinue
                    Write-Host "✓ Images copied successfully!" -ForegroundColor Green
                }
            }
        } else {
            Write-Host "Path not found!" -ForegroundColor Red
        }
    }
    
    "4" {
        Write-Host ""
        Write-Host "Opening images folder..." -ForegroundColor Yellow
        Start-Process explorer.exe $imagesPath
        Write-Host "✓ Folder opened!" -ForegroundColor Green
    }
    
    "5" {
        Write-Host ""
        Write-Host "Checking image sizes..." -ForegroundColor Yellow
        $images = Get-ChildItem $imagesPath -Filter *.* | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|gif|webp)$' }
        
        if ($images.Count -eq 0) {
            Write-Host "No images to check." -ForegroundColor Yellow
        } else {
            foreach ($img in $images) {
                $sizeKB = [math]::Round($img.Length / 1KB, 2)
                $sizeMB = [math]::Round($img.Length / 1MB, 2)
                
                if ($sizeKB -lt 1024) {
                    if ($sizeKB -gt 500) {
                        Write-Host "  $($img.Name): $sizeKB KB ⚠ (Consider optimizing)" -ForegroundColor Yellow
                    } else {
                        Write-Host "  $($img.Name): $sizeKB KB ✓" -ForegroundColor Green
                    }
                } else {
                    Write-Host "  $($img.Name): $sizeMB MB ⚠ (Too large! Optimize this)" -ForegroundColor Red
                }
            }
            Write-Host ""
            Write-Host "Tip: Images should be under 500KB for fast loading." -ForegroundColor Cyan
            Write-Host "Use tinypng.com or squoosh.app to compress images." -ForegroundColor Cyan
        }
    }
    
    "6" {
        Write-Host "Goodbye!" -ForegroundColor Green
        exit
    }
    
    default {
        Write-Host "Invalid choice!" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host "1. Make sure images are named correctly:"
Write-Host "   - profile.jpg (your photo)"
Write-Host "   - project1-event-photography.jpg"
Write-Host "   - project2-brand-campaign.jpg"
Write-Host "   - project3-social-media.jpg"
Write-Host ""
Write-Host "2. Edit index.html to add images (see ADD_IMAGES_GUIDE.md)"
Write-Host ""
Write-Host "3. Test by opening index.html in your browser"
Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
