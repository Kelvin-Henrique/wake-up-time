@echo off
echo 🚀 Configurando WakeUpNow Flutter...
echo.

REM Verificar se o Flutter está instalado
where flutter >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Flutter não encontrado. Por favor, instale o Flutter SDK.
    pause
    exit /b 1
)

echo ✅ Flutter encontrado
flutter --version
echo.

REM Instalar dependências
echo 📦 Instalando dependências...
flutter pub get

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Erro ao instalar dependências
    pause
    exit /b 1
)

echo ✅ Dependências instaladas
echo.

REM Gerar código
echo 🔨 Gerando código (MobX, Retrofit, JSON)...
flutter pub run build_runner build --delete-conflicting-outputs

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Erro ao gerar código
    pause
    exit /b 1
)

echo ✅ Código gerado com sucesso
echo.

REM Verificar configuração
echo 🔍 Executando flutter doctor...
flutter doctor
echo.

echo ✅ Setup concluído!
echo.
echo 📝 Próximos passos:
echo 1. Configure a URL da API em lib/core/services/service_locator.dart
echo 2. Inicie o backend (WakeUpNow.API)
echo 3. Execute: flutter run
echo.
echo 📖 Para mais informações, leia EXECUTAR.md
echo.
pause
