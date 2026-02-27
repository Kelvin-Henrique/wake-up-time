# WakeUpNow Flutter - Quick Start Guide

## ⚡ Setup Rápido (5 minutos)

### 1. Pre-requisitos
```bash
flutter --version  # Deve ser 3.0+
```

### 2. Setup Automático

**Windows:**
```bash
cd wakeupnow_flutter
setup.bat
```

**Linux/Mac:**
```bash
cd wakeupnow_flutter
chmod +x setup.sh
./setup.sh
```

### 3. Configurar API

Edite `lib/core/services/service_locator.dart`:

```dart
baseUrl: 'http://10.0.2.2:5000/api',  // Android Emulator
// ou
baseUrl: 'http://192.168.1.XXX:5000/api',  // Seu IP local
```

### 4. Rodar

```bash
flutter run
```

## 🎯 Estrutura do Projeto

```
wakeupnow_flutter/
├── lib/
│   ├── core/           # Configurações, tema, utils
│   ├── data/           # API, repositories
│   ├── domain/         # Models, DTOs
│   ├── presentation/   # UI, controllers
│   └── main.dart       # Entry point
├── assets/             # Imagens, ícones
├── test/               # Testes
└── pubspec.yaml        # Dependências
```

## 🔑 Funcionalidades Principais

### ✅ Implementado
- Login e Cadastro
- Autenticação JWT
- Navegação protegida
- Home page com hero section
- Sidebar com menu
- Páginas placeholder (Vídeos, Upload, Pagamento)

### 🚧 Próximos Passos
- Player de vídeo
- Upload de arquivos
- Gateway de pagamento
- Perfil de usuário

## 🛠️ Comandos Essenciais

```bash
# Instalar dependências
flutter pub get

# Gerar código
flutter pub run build_runner build --delete-conflicting-outputs

# Rodar app
flutter run

# Hot reload (durante execução)
r

# Hot restart
R

# Limpar build
flutter clean

# Rodar testes
flutter test

# Build release
flutter build apk --release
```

## 🎨 Design

- Tema escuro com paleta prata/cinza
- Mesmos estilos do frontend web
- Componentes reutilizáveis
- Animações suaves

## 🏗️ Arquitetura

- **Clean Architecture**: Separação de camadas
- **Flutter Modular**: Rotas e DI
- **GetIt**: Service Locator
- **MobX**: State management
- **Retrofit + Dio**: HTTP client

## 📱 Dispositivos Suportados

- Android 5.0+ (API 21+)
- iOS 11.0+
- Tablets
- Desktop (futuro)

## 🐛 Problemas Comuns

### Erro de conexão?
```bash
# Android Emulator
adb reverse tcp:5000 tcp:5000
```

### Erro de geração de código?
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Erro de dependências?
```bash
flutter pub cache repair
flutter pub get
```

## 📚 Documentação Completa

- **README.md**: Visão geral e setup
- **EXECUTAR.md**: Guia detalhado de execução
- **ARQUITETURA.md**: Documentação técnica completa

## 🚀 workflow Desenvolvimento

1. **Criar feature**
   ```bash
   git checkout -b feature/nome-feature
   ```

2. **Desenvolver**
   - Criar models/DTOs se necessário
   - Criar/atualizar repository
   - Criar/atualizar controller
   - Criar/atualizar UI

3. **Gerar código**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Testar**
   ```bash
   flutter test
   ```

5. **Commitar**
   ```bash
   git add .
   git commit -m "feat: descrição da feature"
   git push origin feature/nome-feature
   ```

## 💡 Dicas

- Use `const` sempre que possível
- Controllers são singletons via GetIt
- Arquivos `.g.dart` não vão para o Git
- Use `Observer` para reatividade MobX
- Validações ficam em `core/utils/validators.dart`
- Cores em `core/theme/app_theme.dart`

## 📞 Suporte

- Documentação Flutter: https://flutter.dev/docs
- Pub.dev: https://pub.dev
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter

---

**Pronto para começar! 🎉**

Execute `flutter run` e comece a desenvolver!
