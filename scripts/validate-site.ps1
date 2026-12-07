# Tests básicos — fazluiz3d-ecosystem
# Valida: DOCTYPE, enlaces internos, scripts referenciados.
# Ejecutar: powershell -ExecutionPolicy Bypass -File scripts\validate-site.ps1

$ErrorActionPreference = "Stop"
$root = "C:\Users\USER\Documents\PROYECTOS\fazluiz3d-ecosystem"
$index = Join-Path $root "index.html"
$failures = 0

function Test-FileExists($path, $desc) {
    if (Test-Path -LiteralPath $path) {
        Write-Host "OK  : $desc"
    } else {
        Write-Host "FALLA: $desc -> $path"
        $script:failures++
    }
}

# 1. DOCTYPE en index.html
$html = Get-Content -LiteralPath $index -Raw
if ($html -match "<!DOCTYPE\s+html>") {
    Write-Host "OK  : index.html tiene DOCTYPE"
} else {
    Write-Host "FALLA: index.html no tiene DOCTYPE"
    $failures++
}

# 2. Enlaces internos (href) en index.html
$links = @("index.html", "docs.html", "accesibilidad.html", "privacidad.html", "404.html", "ampliacion.html")
foreach ($link in $links) {
    Test-FileExists (Join-Path $root $link) "enlace $link"
}

# 3. Scripts locales en index.html
$scripts = @("hero.js", "site-hero.js")
foreach ($script in $scripts) {
    Test-FileExists (Join-Path $root $script) "script $script"
}

# 4. Script externo con ruta absoluta (debe existir o ser advertencia)
$extScript = "C:\Users\USER\workspace\repositorios\heyduck\legacy\omega-superpowers-client.js"
if (Test-Path -LiteralPath $extScript) {
    Write-Host "OK  : script externo $extScript"
} else {
    Write-Host "AVISO: script externo no encontrado $extScript (ruta absoluta de Windows)"
}

Write-Host ""
if ($failures -eq 0) {
    Write-Host "RESULTADO: TODOS LOS TESTS PASARON"
    exit 0
} else {
    Write-Host "RESULTADO: $failures TEST(S) FALLARON"
    exit 1
}
