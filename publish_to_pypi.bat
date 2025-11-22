@echo off
REM Script para publicar DocLatam no PyPI
REM Desenvolvido por Sanches Tech

echo ========================================
echo   DocLatam - Publicacao no PyPI
echo ========================================
echo.

REM Verificar se as ferramentas estao instaladas
echo [1/6] Verificando ferramentas necessarias...
python -m pip show build >nul 2>&1
if errorlevel 1 (
    echo [!] Instalando 'build'...
    python -m pip install --upgrade build
)

python -m pip show twine >nul 2>&1
if errorlevel 1 (
    echo [!] Instalando 'twine'...
    python -m pip install --upgrade twine
)

echo [OK] Ferramentas instaladas
echo.

REM Executar testes
echo [2/6] Executando testes...
python -m pytest
if errorlevel 1 (
    echo [ERRO] Testes falharam! Corrija antes de publicar.
    pause
    exit /b 1
)
echo [OK] Todos os testes passaram
echo.

REM Limpar builds anteriores
echo [3/6] Limpando builds anteriores...
if exist dist rmdir /s /q dist
if exist build rmdir /s /q build
if exist src\doclatam.egg-info rmdir /s /q src\doclatam.egg-info
echo [OK] Limpeza concluida
echo.

REM Construir o pacote
echo [4/6] Construindo o pacote...
python -m build
if errorlevel 1 (
    echo [ERRO] Falha ao construir o pacote!
    pause
    exit /b 1
)
echo [OK] Pacote construido com sucesso
echo.

REM Verificar o pacote
echo [5/6] Verificando o pacote...
python -m twine check dist/*
if errorlevel 1 (
    echo [ERRO] Verificacao do pacote falhou!
    pause
    exit /b 1
)
echo [OK] Pacote verificado
echo.

REM Perguntar qual repositorio
echo [6/6] Escolha o repositorio:
echo   1. TestPyPI (recomendado para testes)
echo   2. PyPI (producao - REAL)
echo.
set /p choice="Digite 1 ou 2: "

if "%choice%"=="1" (
    echo.
    echo Publicando no TestPyPI...
    echo Use: pip install --index-url https://test.pypi.org/simple/ doclatam
    echo.
    python -m twine upload --repository testpypi dist/*
) else if "%choice%"=="2" (
    echo.
    echo ========================================
    echo   ATENCAO: Publicacao REAL no PyPI!
    echo ========================================
    echo Esta acao nao pode ser desfeita.
    echo Certifique-se de que a versao esta correta.
    echo.
    set /p confirm="Digite 'SIM' para confirmar: "
    if /i "%confirm%"=="SIM" (
        echo.
        echo Publicando no PyPI...
        python -m twine upload dist/*
        if errorlevel 0 (
            echo.
            echo ========================================
            echo   SUCESSO! Pacote publicado no PyPI
            echo ========================================
            echo.
            echo Agora qualquer pessoa pode instalar com:
            echo   pip install doclatam
            echo.
            echo Verifique em: https://pypi.org/project/doclatam/
            echo.
        )
    ) else (
        echo Publicacao cancelada.
    )
) else (
    echo Opcao invalida!
    pause
    exit /b 1
)

echo.
echo Processo concluido!
pause
