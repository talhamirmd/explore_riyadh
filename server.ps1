# A small web server for this folder. It uses only what Windows already has.
# It listens on localhost, so other computers cannot reach it.
param([int]$Port = 8000, [switch]$NoBrowser)

$root = [IO.Path]::GetFullPath($PSScriptRoot).TrimEnd('\')
$types = @{
  '.html' = 'text/html; charset=utf-8'; '.css' = 'text/css; charset=utf-8'; '.js' = 'text/javascript; charset=utf-8'
  '.svg' = 'image/svg+xml'; '.webp' = 'image/webp'; '.woff2' = 'font/woff2'; '.txt' = 'text/plain; charset=utf-8'
}
$address = "http://localhost:$Port/"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($address)
try { $listener.Start() }
catch {
  Write-Host "Could not start on $address" -ForegroundColor Red
  Write-Host "Is it already running in another window? If not, change the port number in START.bat."
  exit 1
}
Write-Host "Running at $address"
Write-Host "Close this window, or press Ctrl+C, to stop."
if (-not $NoBrowser) { Start-Process $address }

try {
  while ($listener.IsListening) {
    $next = $listener.GetContextAsync()
    while (-not $next.Wait(200)) { }          # short waits, so that Ctrl+C works
    $request = $next.Result.Request
    $response = $next.Result.Response
    try {
      $name = [Uri]::UnescapeDataString($request.Url.AbsolutePath).TrimStart('/')
      if ($name -eq '' -or $name.EndsWith('/')) { $name += 'index.html' }
      $file = [IO.Path]::GetFullPath([IO.Path]::Combine($root, $name))
      $type = $types[[IO.Path]::GetExtension($file).ToLower()]
      $inside = $file.StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase)
      $response.Headers.Add('Cache-Control', 'no-cache')
      if ($request.HttpMethod -notin 'GET', 'HEAD') { $response.StatusCode = 405 }
      elseif (-not $inside -or -not $type -or -not [IO.File]::Exists($file)) { $response.StatusCode = 404 }
      else {
        $bytes = [IO.File]::ReadAllBytes($file)
        $response.ContentType = $type
        $response.ContentLength64 = $bytes.Length
        if ($request.HttpMethod -eq 'GET') { $response.OutputStream.Write($bytes, 0, $bytes.Length) }
      }
    }
    catch { try { $response.StatusCode = 500 } catch { } }      # for example: the browser closed the connection
    finally { try { $response.Close() } catch { } }
  }
}
finally { $listener.Close() }
