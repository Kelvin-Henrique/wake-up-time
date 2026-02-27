#!/bin/bash

echo "🚀 Configurando WakeUpNow Flutter..."
echo ""

# Verificar se o Flutter está instalado
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter não encontrado. Por favor, instale o Flutter SDK."
    exit 1
fi

echo "✅ Flutter encontrado"
flutter --version
echo ""

# Instalar dependências
echo "📦 Instalando dependências..."
flutter pub get

if [ $? -ne 0 ]; then
    echo "❌ Erro ao instalar dependências"
    exit 1
fi

echo "✅ Dependências instaladas"
echo ""

# Gerar código
echo "🔨 Gerando código (MobX, Retrofit, JSON)..."
flutter pub run build_runner build --delete-conflicting-outputs

if [ $? -ne 0 ]; then
    echo "❌ Erro ao gerar código"
    exit 1
fi

echo "✅ Código gerado com sucesso"
echo ""

# Verificar configuração
echo "🔍 Executando flutter doctor..."
flutter doctor
echo ""

echo "✅ Setup concluído!"
echo ""
echo "📝 Próximos passos:"
echo "1. Configure a URL da API em lib/core/services/service_locator.dart"
echo "2. Inicie o backend (WakeUpNow.API)"
echo "3. Execute: flutter run"
echo ""
echo "📖 Para mais informações, leia EXECUTAR.md"
