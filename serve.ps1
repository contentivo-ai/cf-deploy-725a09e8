# Serve this project locally and open it in your browser.
$Port = 8080
if ($args.Count -gt 0) { $Port = $args[0] }
$Url = "http://localhost:$Port/None"

if (Get-Command npx -ErrorAction SilentlyContinue) {
    Write-Host "Serving at $Url"
    Start-Process $Url
    npx --yes serve . --listen $Port
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "Serving at $Url"
    Start-Job { Start-Sleep 1; Start-Process $using:Url } | Out-Null
    python -m http.server $Port
} else {
    Write-Error "Install Node.js or Python 3 to serve this project."
    exit 1
}
