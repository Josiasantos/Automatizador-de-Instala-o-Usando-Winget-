# 🤝 Guia de Contribuição

Obrigado por considerar contribuir para o **Instalador de Softwares**! Este documento fornece diretrizes para tornar o processo de contribuição simples e efetivo.

## 📋 Código de Conduta

Esperamos que todos os contribuintes sigam nosso código de conduta baseado em respeito mútuo e inclusão.

## 🐛 Reportando Bugs

Antes de criar um relatório de bug, verifique se o problema já foi relatado.

### Template de Bug Report

```markdown
**Descrição do Bug:**
[Descrição clara do bug]

**Passos para Reproduzir:**
1. [Primeiro passo]
2. [Segundo passo]
3. [...]

**Comportamento Esperado:**
[O que deveria acontecer]

**Comportamento Observado:**
[O que realmente acontece]

**Ambiente:**
- Windows: [versão]
- PowerShell: [versão]
- Versão do Script: [versão]

**Screenshots/Logs:**
[Se aplicável]
```

## 💡 Sugestões de Melhoria

### Template de Feature Request

```markdown
**Descrição da Feature:**
[Descrição clara]

**Motivação e Contexto:**
[Por que isso é uma boa ideia?]

**Possível Implementação:**
[Ideias de como implementar]
```

## 🔄 Enviando Pull Requests

### Prerequisitos

- PowerShell 5.1+
- Windows 10+
- Git instalado

### Processo de PR

1. **Fork o repositório**

```bash
git clone https://github.com/seu-usuario/instalador-softwares.git
cd instalador-softwares
```

2. **Crie uma branch** para sua feature

```bash
git checkout -b feature/sua-feature-incrivel
```

Use nomes descritivos:
- `feature/nome-descritivo` para novas features
- `fix/nome-descritivo` para correções
- `docs/nome-descritivo` para documentação

3. **Faça suas mudanças** e teste localmente

```powershell
# Teste o script
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
.\instalar-softwares.ps1
```

4. **Commit com mensagens descritivas**

```bash
git commit -m "Descrição clara do que foi feito"
```

Boas práticas para commits:
- Use imperativos ("Adiciona" em vez de "Adicionado")
- Primeira linha até 50 caracteres
- Seja específico e descritivo

5. **Push para sua fork**

```bash
git push origin feature/sua-feature-incrivel
```

6. **Abra um Pull Request** no GitHub

### Template de PR

```markdown
## Descrição
[Descrição clara das mudanças]

## Tipo de Mudança
- [ ] Bug fix
- [ ] Nova feature
- [ ] Atualização de documentação

## Como foi testado?
[Descreva os testes que realizou]

## Checklist
- [ ] Meu código funciona localmente
- [ ] Testei o script
- [ ] Atualizei a documentação se necessário
- [ ] Sem erros ou warnings
```

## ✍️ Styleguide para PowerShell

### Convenções de Código

```powershell
# Use CamelCase para variáveis
$MeusoftwAres = @()

# Use PascalCase para funções
function Install-Software {
    param(
        [Parameter(Mandatory=$true)]
        [string]$SoftwareName
    )
}

# Use comentários descritivos
# Use # para comentários de linha simples
<#
    Use este formato para comentários de bloco
#>

# Mantenha linhas com no máximo 100 caracteres
```

## 🧪 Testes

Antes de submeter um PR:

1. **Teste localmente**
   ```powershell
   .\instalar-softwares.ps1
   ```

2. **Verifique a sintaxe**
   ```powershell
   [System.Management.Automation.PSParser]::Tokenize(
       (Get-Content 'instalar-softwares.ps1'), [ref]$null
   )
   ```

3. **Teste com programas diferentes**

## ✨ Agradecimentos Especiais

Obrigado a todos que contribuem para melhorar este projeto! Suas contribuições significam muito. 🙌

---

**Última atualização:** 24 de abril de 2026
