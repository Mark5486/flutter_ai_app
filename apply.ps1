$ErrorActionPreference = 'Stop'
Copy-Item -Force -Recurse .\files\lib\* .\lib\
Copy-Item -Force -Recurse .\files\test\* .\test\
Write-Host 'flutter_ai_app-image-cache-and-errors applied'
