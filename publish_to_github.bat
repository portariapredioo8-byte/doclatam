@echo off
echo ========================================
echo   DocLatam - GitHub Publication Script
echo   by Sanches Tech
echo ========================================
echo.

REM Check if git is initialized
if not exist ".git" (
    echo [ERROR] Git repository not initialized!
    echo Run: git init
    pause
    exit /b 1
)

echo [1/5] Configuring git user...
git config user.name "Sanches Tech"
git config user.email "contact@sanchestech.com"

echo [2/5] Adding all files...
git add -A

echo [3/5] Creating commit...
git commit -m "feat: initial release v1.0.0 - DocLatam by Sanches Tech

- 11 países latino-americanos suportados
- 40+ validadores implementados
- Geração de dados (Data Faker)
- Integração Pydantic
- Property-based testing com Hypothesis
- 57 testes (100%% sucesso)
- CI/CD com GitHub Actions"

echo.
echo ========================================
echo   ATENÇÃO: Próximos Passos Manuais
echo ========================================
echo.
echo 1. Crie o repositório no GitHub:
echo    - Acesse: https://github.com/new
echo    - Nome: doclatam
echo    - Descrição: 🌎 A melhor biblioteca de validação de documentos da América Latina
echo    - Público
echo    - NÃO inicialize com README/LICENSE/.gitignore
echo.
echo 2. Após criar, copie a URL do repositório
echo    (exemplo: https://github.com/SEU_USUARIO/doclatam.git)
echo.
echo 3. Execute os comandos:
echo    git remote add origin URL_DO_REPOSITORIO
echo    git branch -M main
echo    git push -u origin main
echo.
pause
