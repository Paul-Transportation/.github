function gpush {
    git push @args
    if ($LASTEXITCODE -ne 0) { return }

    $branch = git rev-parse --abbrev-ref HEAD 2>$null
    if (-not $branch -or $branch -in @('main', 'master')) { return }

    $remoteUrl = git config --get remote.origin.url 2>$null
    if (-not $remoteUrl) { return }

    # Normalize SSH and HTTPS forms to a plain https://github.com/owner/repo URL
    $repoUrl = $remoteUrl `
        -replace '^git@github\.com:', 'https://github.com/' `
        -replace '\.git$', ''

    Write-Host ""
    Write-Host "-> Create or view a pull request for '$branch':" -ForegroundColor Cyan
    Write-Host "  $repoUrl/pull/new/$branch" -ForegroundColor Yellow
    Write-Host ""
}
