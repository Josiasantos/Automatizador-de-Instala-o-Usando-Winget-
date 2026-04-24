Write-Host "--- Iniciando Instalação de Softwares Básicos ---" -ForegroundColor Cyan
Write-Host "Isso pode levar alguns minutos...`n" -ForegroundColor Gray

# Lista de IDs dos programas no Winget com nomes amigáveis
$programas = @(
    @{ ID = "Google.Chrome"; Nome = "Google Chrome" },
    @{ ID = "Adobe.Acrobat.Reader.64-bit"; Nome = "Adobe Reader" },
    @{ ID = "7zip.7zip"; Nome = "7-Zip" },
    @{ ID = "VideoLAN.VLC"; Nome = "VLC Media Player" },
    @{ ID = "Notepad++.Notepad++"; Nome = "Notepad++" }
)

$sucesso = 0
$falhas = 0

foreach ($app in $programas) {
    $appId = $app.ID
    $appNome = $app.Nome
    
    Write-Host "Instalando: $appNome..." -ForegroundColor Yellow
    
    # Instalar com timeout e capturar resultado
    try {
        winget install --id $appId -h --accept-package-agreements --accept-source-agreements 2>&1 | Out-Null
        
        if ($LASTEXITCODE -eq 0 -or $LASTEXITCODE -eq 1) {
            Write-Host "  ✓ Sucesso: $appNome" -ForegroundColor Green
            $sucesso++
        } else {
            Write-Host "  ✗ Erro ao instalar $appNome (Código: $LASTEXITCODE)" -ForegroundColor Red
            $falhas++
        }
    } catch {
        Write-Host "  ✗ Erro: $_" -ForegroundColor Red
        $falhas++
    }
}

Write-Host "`n--- Processo Finalizado ---" -ForegroundColor Cyan
Write-Host "Sucessos: $sucesso | Falhas: $falhas" -ForegroundColor Yellow
Write-Host "Pressione qualquer tecla para fechar..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
