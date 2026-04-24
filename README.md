# 📦 Instalador de Softwares Automático

![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue)
![Windows](https://img.shields.io/badge/Windows-10%2B-green)
![License](https://img.shields.io/badge/License-MIT-yellow)
![Status](https://img.shields.io/badge/Status-Active-brightgreen)
![Version](https://img.shields.io/badge/Version-1.0.0-blue)

> Script PowerShell automatizado para instalar múltiplos softwares via Winget com feedback visual e tratamento de erros robusto.

## 📋 Índice

- [Características](#-características)
- [Requisitos](#-requisitos)
- [Instalação](#-instalação)
- [Uso](#-uso)
- [Configuração](#-configuração)
- [Programas Instalados](#-programas-instalados)
- [Personalização](#-personalização)
- [Troubleshooting](#-troubleshooting)
- [Contribuindo](#-contribuindo)

## ✨ Características

- 🎯 **Instalação Automática** - Instala múltiplos programas em um comando
- 🎨 **Feedback Visual** - Cores, emojis e mensagens claras
- 🔄 **Tratamento de Erros** - Try-Catch e verificação de códigos de saída
- 📊 **Estatísticas** - Contagem de sucessos e falhas
- ⚡ **Rápido** - Instala eficientemente
- 🛑 **Robusto** - Continua mesmo se um programa falhar
- 📝 **Log de Execução** - Rastreia o que foi instalado
- 🔧 **Customizável** - Fácil adicionar/remover programas

## 📋 Requisitos

### Sistema

| Requisito | Versão Mínima |
|-----------|--------------|
| Windows | 10 (21H2) |
| PowerShell | 5.1 |
| Permissões | Administrador |
| Conexão | Internet (recomendado) |
| Espaço em Disco | 2 GB livre |

### Dependências

- **Winget** (instalado por padrão no Windows 11)
- **Acesso administrativo**

## 🚀 Instalação

### Método 1: Download Direto

```powershell
# Copie e cole no PowerShell (como Administrador):
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
Invoke-WebRequest -Uri "https://github.com/seu-usuario/instalador-softwares/raw/main/instalar-softwares.ps1" -OutFile "$env:TEMP\instalar.ps1"
& "$env:TEMP\instalar.ps1"
```

### Método 2: Clone do Repositório

```bash
git clone https://github.com/seu-usuario/instalador-softwares.git
cd instalador-softwares
.\instalar-softwares.ps1
```

### Método 3: Manual

1. Clique em **Code** → **Download ZIP**
2. Extraia o arquivo
3. Abra PowerShell como Administrador
4. Execute: `.\instalar-softwares.ps1`

## 📖 Uso

### Uso Básico

```powershell
# 1. Abra PowerShell como Administrador
#    (Clique direito → Executar como administrador)

# 2. Altere a política de execução
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# 3. Navegue até o script
cd C:\Users\seu-usuario\Downloads\instalador-softwares

# 4. Execute
.\instalar-softwares.ps1
```

### Saída Esperada

```
--- Iniciando Instalação de Softwares Básicos ---
Isso pode levar alguns minutos...

Instalando: Google Chrome...
  ✓ Sucesso: Google Chrome

Instalando: Adobe Reader...
  ✓ Sucesso: Adobe Reader

--- Processo Finalizado ---
Sucessos: 5 | Falhas: 0
```

## ⚙️ Configuração

### Adicionar Novos Programas

Edite `instalar-softwares.ps1`:

```powershell
$programas = @(
    @{ ID = "Google.Chrome"; Nome = "Google Chrome" },
    @{ ID = "Microsoft.VisualStudioCode"; Nome = "Visual Studio Code" }
)
```

### Encontrar IDs de Programas

```powershell
winget search "nome-do-programa"
```

## 📦 Programas Instalados

| Programa | ID | Tamanho |
|----------|-----|---------|
| Google Chrome | `Google.Chrome` | ~250 MB |
| Adobe Reader | `Adobe.Acrobat.Reader.64-bit` | ~180 MB |
| 7-Zip | `7zip.7zip` | ~20 MB |
| VLC Media Player | `VideoLAN.VLC` | ~150 MB |
| Notepad++ | `Notepad++.Notepad++` | ~10 MB |

## 🎨 Personalização

### Adicionar Log de Execução

```powershell
$logPath = "$env:USERPROFILE\Desktop\instalacao-log.txt"
"$(Get-Date): Sucessos: $sucesso | Falhas: $falhas" | Out-File -FilePath $logPath -Append
```

### Alterar Cores

```powershell
Write-Host "Instalando..." -ForegroundColor Yellow  # Amarelo
Write-Host "✓ Sucesso" -ForegroundColor Green       # Verde
Write-Host "✗ Erro" -ForegroundColor Red            # Vermelho
```

## 🔧 Troubleshooting

### ❌ Erro: "Script desabilitado"

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### ❌ Erro: "Acesso negado"

Execute PowerShell como Administrador (clique direito → Executar como administrador)

### ❌ Winget não encontrado

Windows 10 não vem com Winget. Instale via Microsoft Store ou [aka.ms/getwinget](https://aka.ms/getwinget)

## 📁 Estrutura do Projeto

```
instalador-softwares/
├── instalar-softwares.ps1      # Script principal
├── README.md                    # Documentação
├── LICENSE                      # Licença MIT
├── CHANGELOG.md                 # Histórico
└── .gitignore                   # Arquivos ignorados
```

## 🤝 Contribuindo

Contribuições são bem-vindas! Abra uma [Issue](https://github.com/seu-usuario/instalador-softwares/issues) para reportar bugs ou sugerir melhorias.

## 📜 Licença

Este projeto está licenciado sob a **Licença MIT** - veja [LICENSE](LICENSE).

---

<div align="center">

**Se este projeto foi útil, considere dar uma ⭐ no GitHub!**

[Reportar Bug](https://github.com/seu-usuario/instalador-softwares/issues) • [Ver Releases](https://github.com/seu-usuario/instalador-softwares/releases)

**Versão:** 1.0.0 | **Status:** ✅ Estável | **Última atualização:** 24 de abril de 2026

</div>
