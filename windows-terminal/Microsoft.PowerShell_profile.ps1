oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\gruvbox.omp.json" | Invoke-Expression
#Jumps to /nvim
function cvim
{
    Set-Location "$env:LOCALAPPDATA\nvim"
}

#Jumps to /projects
function cproj
{
    Set-Location "C:\Users\nzoros\Desktop\NikosFiles\projects"
}

function cadip
{
    Set-Location "C:\Users\nzoros\Desktop\NikosFiles\projects\Cadip_2025"
}

function cadipfr
{
    Set-Location "C:\Users\nzoros\Desktop\NikosFiles\projects\Cadip_2025\frontend"
}

function cadipbc
{
    Set-Location "C:\Users\nzoros\Desktop\NikosFiles\projects\Cadip_2025\backend"
}

# Jump back to your home directory
function chome
{
    Set-Location ~
}

# Git helper function to initialize, commit, and push to a remote repository
function git-construct
{
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$url,

        [string]$message = "Initial commit"
    )

    # Make sure Git is available
    if (-not (Get-Command git -ErrorAction SilentlyContinue))
    {
        Write-Host "❌ Git is not installed or not in PATH." -ForegroundColor Red
        return
    }

    # Check if we're already in a Git repo
    $isRepo = git rev-parse --is-inside-work-tree 2>$null

    if (-not $isRepo)
    {
        Write-Host "🚧 Initializing new Git repository..." -ForegroundColor Yellow
        git init
    } else
    {
        Write-Host "🧭 Already inside a Git repository." -ForegroundColor Yellow
    }

    # Add all files
    Write-Host "📦 Adding all files..."
    git add .

    # Check if there are staged changes
    $status = git diff --cached --name-only
    if (-not $status)
    {
        Write-Host "⚠️  No new changes to commit." -ForegroundColor DarkYellow
    } else
    {
        Write-Host "📝 Creating commit..."
        git commit -m $message
    }

    # Check if remote origin exists
    $hasRemote = git remote get-url origin 2>$null
    if (-not $hasRemote)
    {
        Write-Host "🔗 Adding remote origin -> $url"
        git remote add origin $url
    } else
    {
        Write-Host "🔁 Remote 'origin' already exists. Updating URL..."
        git remote set-url origin $url
    }

    # Rename and push
    Write-Host "⬆️  Pushing to main branch..."
    git branch -M main
    git push -u origin main

    Write-Host "✅ Repository is up to date and pushed successfully!" -ForegroundColor Green
}

function cfd
{
    param (
        [string]$query
    )

    if (-not $query)
    {
        Write-Host "Usage: fdandcd <name>"
        return
    }

    # Search for directories matching query
    $results = fd -t d $query 2>$null

    if (-not $results)
    {
        Write-Host "No matches found"
        return
    }

    $resultsArray = $results -split "`n"

    if ($resultsArray.Count -eq 1)
    {
        Set-Location $resultsArray[0]
        return
    }

    # Multiple results → use fzf if available
    if (Get-Command fzf -ErrorAction SilentlyContinue)
    {
        $selected = $results | fzf
        if ($selected)
        {
            Set-Location $selected
        }
    } else
    {
        # Fallback: simple numbered menu
        for ($i = 0; $i -lt $resultsArray.Count; $i++)
        {
            Write-Host "[$i] $($resultsArray[$i])"
        }

        $choice = Read-Host "Select number"

        if ($choice -match '^\d+$' -and $choice -lt $resultsArray.Count)
        {
            Set-Location $resultsArray[$choice]
        }
    }
}

#nvim -> vim
Set-Alias vim nvim

#Press tab to accept autocompletion in terminal
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineKeyHandler -Key Tab -Function AcceptSuggestion    
Set-PSReadLineKeyHandler -Key Shift+Tab -Function MenuComplete

#npm aliases helpers
function nrd
{
    npm run dev @Args
}


#Symfony aliases
Set-Alias sf symfony
