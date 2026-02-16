# Windows PowerShell installation script for creating-clean-flutter skill

$HomeSkills = Join-Path $env:USERPROFILE ".claude\skills\creating-clean-flutter"

Write-Host "📦 Installing creating-clean-flutter skill..." -ForegroundColor Cyan
Write-Host "   Target: $HomeSkills" -ForegroundColor Gray
Write-Host ""

# Create directory
New-Item -ItemType Directory -Force -Path $HomeSkills | Out-Null

# Copy only necessary files (exclude test/, etc.)
Write-Host "📄 Copying files..." -ForegroundColor Cyan
Copy-Item -Path "clean_flutter.py" -Destination $HomeSkills -Force
Copy-Item -Path "SKILL.md" -Destination $HomeSkills -Force
Copy-Item -Path "README.md" -Destination $HomeSkills -Force
Copy-Item -Path "LICENSE" -Destination $HomeSkills -Force
Copy-Item -Path "install.sh" -Destination $HomeSkills -Force
Copy-Item -Path "install.ps1" -Destination $HomeSkills -Force

Write-Host ""
Write-Host "✅ Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "🎯 Features:" -ForegroundColor Yellow
Write-Host "   • Minimal Flutter projects (no MyHomePage)"
Write-Host "   • No comments in code"
Write-Host "   • Strict linting enabled"
Write-Host "   • CI/CD ready (GitHub Actions)"
Write-Host "   • AI auto-invocation enabled"
Write-Host ""
Write-Host "🚀 Usage:" -ForegroundColor Yellow
Write-Host "   Ask Claude: 'Create a Flutter app called my_app'"
Write-Host "   Or manually: /creating-clean-flutter <project_name>"
Write-Host ""
Write-Host "💡 Tip: Restart Claude Code to ensure the skill is loaded." -ForegroundColor Gray
