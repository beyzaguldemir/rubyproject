# PowerShell script to upload project to GitHub
$projectPath = "C:\Users\ASUS\OneDrive - samsun.edu.tr\Masaüstü\blog_api"

# Navigate to project directory
Set-Location $projectPath

# Initialize git if not already done
if (-not (Test-Path ".git")) {
    git init
}

# Add all project files except .cursor directory
git add README.md
git add .gitignore
git add *.rb
git add *.md
git add *.json
git add *.txt
git add *.pdf
git add app/
git add config/
git add db/
git add bin/
git add spec/
git add test/
git add Gemfile
git add Gemfile.lock
git add Rakefile
git add config.ru

# Commit changes
git commit -m "first commit"

# Set main branch
git branch -M main

# Add remote origin
git remote add origin https://github.com/beyzaguldemir/rubyproject.git

# Push to GitHub
git push -u origin main
