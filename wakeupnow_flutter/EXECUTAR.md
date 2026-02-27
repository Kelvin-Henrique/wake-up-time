# Guia de Execução - WakeUpNow Flutter

## 📋 Pré-requisitos

1. **Flutter SDK**
   - Versão 3.0 ou superior
   - Execute: `flutter --version` para verificar

2. **Backend API**
   - WakeUpNow.API deve estar rodando
   - Por padrão na porta 5000
   - URL: http://localhost:5000/api

## 🚀 Primeiro Setup

### 1. Instalar Dependências

```bash
cd wakeupnow_flutter
flutter pub get
```

### 2. Gerar Código (MobX, Retrofit, JSON Serialization)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Aguarde a geração dos arquivos `.g.dart`.

### 3. Configurar URL da API

Edite o arquivo `lib/core/services/service_locator.dart`:

```dart
baseUrl: 'http://SEU_IP:5000/api', // Altere para o IP do seu backend
```

**Importante**: 
- No Android Emulator: use `10.0.2.2` para localhost
- No iOS Simulator: use `localhost` funciona
- Em dispositivo físico: use o IP da sua máquina na rede local

Exemplo:
```dart
baseUrl: 'http://10.0.2.2:5000/api', // Android Emulator
// ou
baseUrl: 'http://192.168.1.100:5000/api', // Dispositivo físico
```

## ▶️ Executar o App

### Modo Debug

```bash
flutter run
```

### Escolher Dispositivo Específico

```bash
# Listar dispositivos disponíveis
flutter devices

# Executar em dispositivo específico
flutter run -d <device_id>
```

### Hot Reload

Durante a execução:
- Pressione `r` para hot reload
- Pressione `R` para hot restart
- Pressione `q` para sair

## 🔧 Solução de Problemas

### Erro: "No device found"

```bash
# Para Android
flutter emulators
flutter emulators --launch <emulator_id>

# Para iOS (apenas macOS)
open -a Simulator
```

### Erro de Build Runner

Se houver erros na geração de código:

```bash
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Erro de Conexão com API

1. Verifique se o backend está rodando:
   ```bash
   curl http://localhost:5000/api
   ```

2. Verifique o IP configurado no `service_locator.dart`

3. No Android, certifique-se de que o emulador pode acessar localhost:
   ```bash
   adb reverse tcp:5000 tcp:5000
   ```

### Limpar Cache e Rebuild

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## 📱 Build para Produção

### Android APK

```bash
flutter build apk --release
```

O APK estará em: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (Google Play)

```bash
flutter build appbundle --release
```

### iOS (macOS apenas)

```bash
flutter build ios --release
```

Depois abra o Xcode para assinar e publicar.

## 🧪 Testes

### Executar Todos os Testes

```bash
flutter test
```

### Executar Testes Específicos

```bash
flutter test test/controllers/auth_controller_test.dart
```

## 📊 Análise de Código

```bash
flutter analyze
```

## 🔍 Debugging

### Visual Studio Code

1. Abra o projeto no VS Code
2. Instale a extensão Flutter
3. Pressione F5 para iniciar o debug

### Android Studio

1. Abra o projeto no Android Studio
2. Selecione um dispositivo/emulador
3. Clique no botão Run (▶️)

### DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

Depois execute o app e clique no link que aparece no console.

## 📦 Estrutura de Comandos Úteis

```bash
# Ver versão do Flutter
flutter --version

# Ver dispositivos conectados
flutter devices

# Limpar build
flutter clean

# Atualizar dependências
flutter pub upgrade

# Ver outdated packages
flutter pub outdated

# Formatar código
flutter format .

# Gerar ícones (se configurado)
flutter pub run flutter_launcher_icons:main

# Gerar splash screen (se configurado)
flutter pub run flutter_native_splash:create
```

## 🌐 Variáveis de Ambiente

Para diferentes ambientes (dev, staging, prod), você pode criar arquivos de configuração:

```dart
// lib/core/config/app_config.dart
class AppConfig {
  static const String apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:5000/api',
  );
}
```

Executar com variável:
```bash
flutter run --dart-define=API_URL=http://production.com/api
```

## ✅ Checklist Antes de Executar

- [ ] Flutter SDK instalado e atualizado
- [ ] Backend API rodando
- [ ] Dependências instaladas (`flutter pub get`)
- [ ] Código gerado (`build_runner`)
- [ ] URL da API configurada corretamente
- [ ] Dispositivo/Emulador conectado
- [ ] Nenhum erro no `flutter doctor`

## 📞 Suporte

Se encontrar problemas:

1. Execute `flutter doctor` e corrija os problemas
2. Verifique as issues no repositório
3. Consulte a documentação do Flutter: https://flutter.dev/docs
