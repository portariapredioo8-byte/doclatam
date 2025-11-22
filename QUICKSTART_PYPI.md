# 🚀 Guia Rápido: Publicar no PyPI

## ✅ Pré-requisitos Concluídos
- [x] Pacote construído com sucesso
- [x] Verificação do Twine passou
- [x] Estrutura do projeto correta

## 📋 Próximos Passos

### 1️⃣ Criar Conta no PyPI

**Opção A: TestPyPI (Recomendado para primeiro teste)**
1. Acesse: https://test.pypi.org/account/register/
2. Crie sua conta
3. Ative 2FA (autenticação de dois fatores)
4. Crie um API Token:
   - Vá em: https://test.pypi.org/manage/account/token/
   - Clique em "Add API token"
   - Nome: `doclatam-test`
   - Escopo: "Entire account"
   - **COPIE O TOKEN** (começa com `pypi-`)

**Opção B: PyPI Real (Produção)**
1. Acesse: https://pypi.org/account/register/
2. Crie sua conta
3. Ative 2FA (autenticação de dois fatores)
4. Crie um API Token:
   - Vá em: https://pypi.org/manage/account/token/
   - Clique em "Add API token"
   - Nome: `doclatam-upload`
   - Escopo: "Entire account"
   - **COPIE O TOKEN** (começa com `pypi-`)

### 2️⃣ Publicar no TestPyPI (Teste)

```bash
# No terminal, execute:
python -m twine upload --repository testpypi dist/*

# Quando solicitado:
# Username: __token__
# Password: [cole seu token do TestPyPI]
```

Depois teste a instalação:
```bash
pip install --index-url https://test.pypi.org/simple/ doclatam
```

### 3️⃣ Publicar no PyPI Real

```bash
# Execute o script automatizado:
.\publish_to_pypi.bat

# OU manualmente:
python -m twine upload dist/*

# Quando solicitado:
# Username: __token__
# Password: [cole seu token do PyPI]
```

### 4️⃣ Verificar Publicação

Após publicar, verifique em:
- **TestPyPI**: https://test.pypi.org/project/doclatam/
- **PyPI**: https://pypi.org/project/doclatam/

Agora qualquer pessoa pode instalar com:
```bash
pip install doclatam
```

## 🔄 Atualizações Futuras

Para publicar uma nova versão:

1. **Atualizar versão** em `pyproject.toml`:
   ```toml
   version = "1.0.1"  # ou 1.1.0, 2.0.0
   ```

2. **Atualizar** `CHANGELOG.md`

3. **Limpar e reconstruir**:
   ```bash
   # Limpar builds anteriores
   Remove-Item -Recurse -Force dist, build, *.egg-info -ErrorAction SilentlyContinue
   
   # Reconstruir
   python -m build
   
   # Publicar
   python -m twine upload dist/*
   ```

4. **Criar tag no Git**:
   ```bash
   git tag v1.0.1
   git push origin v1.0.1
   ```

## 🆘 Problemas Comuns

### "File already exists"
- Você já publicou essa versão
- Incremente a versão no `pyproject.toml`

### "Invalid authentication"
- Verifique se está usando `__token__` como username
- Verifique se o token está correto

### "Package name already taken"
- Verifique se o nome `doclatam` já existe no PyPI
- Se sim, escolha outro nome ou entre em contato com o proprietário

## 📚 Recursos

- [Documentação PyPI](https://packaging.python.org/tutorials/packaging-projects/)
- [Twine Docs](https://twine.readthedocs.io/)
- [SPDX License List](https://spdx.org/licenses/)

---

**Desenvolvido por Sanches Tech** 🚀
