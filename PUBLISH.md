# 📦 Guia de Publicação no PyPI

Este guia explica como publicar o DocLatam no PyPI para que qualquer pessoa possa instalar com `pip install doclatam`.

## 🔧 Pré-requisitos

### 1. Criar conta no PyPI
- Acesse: https://pypi.org/account/register/
- Crie sua conta
- **Importante**: Ative a autenticação de dois fatores (2FA)

### 2. Criar conta no TestPyPI (opcional, para testes)
- Acesse: https://test.pypi.org/account/register/
- Crie sua conta de teste

### 3. Instalar ferramentas necessárias
```bash
pip install --upgrade build twine
```

## 📝 Passos para Publicação

### Passo 1: Verificar a estrutura do projeto
Certifique-se de que todos os arquivos estão corretos:
- ✅ `pyproject.toml` configurado
- ✅ `README.md` completo
- ✅ `LICENSE` presente
- ✅ Código fonte em `src/doclatam/`
- ✅ Testes passando

### Passo 2: Limpar builds anteriores
```bash
# Windows PowerShell
Remove-Item -Recurse -Force dist, build, *.egg-info -ErrorAction SilentlyContinue
```

### Passo 3: Construir o pacote
```bash
python -m build
```

Isso criará:
- `dist/doclatam-1.0.0.tar.gz` (código fonte)
- `dist/doclatam-1.0.0-py3-none-any.whl` (wheel)

### Passo 4: Verificar o pacote
```bash
twine check dist/*
```

### Passo 5: Testar no TestPyPI (RECOMENDADO)
```bash
# Upload para TestPyPI
twine upload --repository testpypi dist/*

# Você será solicitado:
# Username: __token__
# Password: seu-token-do-testpypi
```

Depois teste a instalação:
```bash
pip install --index-url https://test.pypi.org/simple/ doclatam
```

### Passo 6: Publicar no PyPI REAL
```bash
twine upload dist/*

# Você será solicitado:
# Username: __token__
# Password: seu-token-do-pypi
```

## 🔑 Configurar Token de API (Recomendado)

### Criar Token no PyPI:
1. Acesse: https://pypi.org/manage/account/token/
2. Clique em "Add API token"
3. Nome: "doclatam-upload"
4. Escopo: "Entire account" (ou específico para o projeto após primeira publicação)
5. Copie o token (começa com `pypi-`)

### Configurar no arquivo `.pypirc`:
Crie o arquivo `C:\Users\VISION\.pypirc`:

```ini
[distutils]
index-servers =
    pypi
    testpypi

[pypi]
username = __token__
password = pypi-SEU_TOKEN_AQUI

[testpypi]
username = __token__
password = pypi-SEU_TOKEN_DE_TESTE_AQUI
repository = https://test.pypi.org/legacy/
```

**⚠️ IMPORTANTE**: Nunca commite este arquivo no Git!

## 🚀 Script Automatizado

Use o script `publish_to_pypi.bat` para automatizar o processo.

## 📋 Checklist Pré-Publicação

- [ ] Versão atualizada no `pyproject.toml`
- [ ] `CHANGELOG.md` atualizado
- [ ] Todos os testes passando (`pytest`)
- [ ] README.md revisado
- [ ] Licença correta
- [ ] `.gitignore` configurado (não incluir `dist/`, `build/`)
- [ ] Token do PyPI configurado

## 🔄 Atualizações Futuras

Para publicar uma nova versão:

1. Atualize a versão em `pyproject.toml`:
   ```toml
   version = "1.0.1"  # ou 1.1.0, 2.0.0, etc.
   ```

2. Atualize o `CHANGELOG.md`

3. Crie uma tag no Git:
   ```bash
   git tag v1.0.1
   git push origin v1.0.1
   ```

4. Limpe e reconstrua:
   ```bash
   Remove-Item -Recurse -Force dist, build, *.egg-info -ErrorAction SilentlyContinue
   python -m build
   twine upload dist/*
   ```

## 🆘 Solução de Problemas

### Erro: "File already exists"
- Você já publicou essa versão. Incremente a versão no `pyproject.toml`

### Erro: "Invalid or non-existent authentication"
- Verifique seu token do PyPI
- Certifique-se de usar `__token__` como username

### Erro: "Package name already taken"
- O nome `doclatam` já existe no PyPI
- Escolha outro nome ou entre em contato com o proprietário

## 📚 Recursos

- [PyPI](https://pypi.org/)
- [TestPyPI](https://test.pypi.org/)
- [Documentação Oficial](https://packaging.python.org/tutorials/packaging-projects/)
- [Twine Docs](https://twine.readthedocs.io/)

---

**Desenvolvido por Sanches Tech** 🚀
