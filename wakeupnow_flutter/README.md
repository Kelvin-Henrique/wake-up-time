# WakeUpNow Flutter

Aplicativo mobile da plataforma WakeUpNow - Plataforma de Vídeos Educacionais.

## 🚀 Arquitetura

Este projeto foi desenvolvido seguindo as melhores práticas de arquitetura Flutter:

- **Flutter Modular**: Gerenciamento de rotas e injeção de dependências modular
- **GetIt**: Service Locator para injeção de dependências global
- **MobX**: Gerenciamento de estado reativo com controllers
- **Retrofit + Dio**: Cliente HTTP type-safe para integração com API
- **Clean Architecture**: Separação de camadas (Domain, Data, Presentation)

## 📁 Estrutura do Projeto

```
lib/
├── core/
│   ├── guards/           # Route guards (AuthGuard)
│   ├── services/         # Service Locator setup
│   └── theme/           # Tema e cores do app
├── data/
│   ├── network/         # Configuração Dio
│   ├── repositories/    # Repositórios de dados
│   └── services/        # API Services (Retrofit)
├── domain/
│   ├── dto/            # Data Transfer Objects
│   └── models/         # Modelos de domínio
└── presentation/
    ├── controllers/    # Controllers MobX
    ├── pages/         # Páginas do app
    └── widgets/       # Widgets reutilizáveis
```

## 🎨 Design

O design segue o mesmo padrão visual do frontend web:
- Paleta de cores prata/cinza (silver theme)
- Background escuro com glows sutis
- Border radius consistente
- Tipografia moderna e legível

## 🔧 Configuração

### Pré-requisitos

- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code
- Backend API rodando (WakeUpNow.API)

### Instalação

1. Clone o repositório
2. Instale as dependências:

```bash
flutter pub get
```

3. Gere os arquivos de código (MobX, Retrofit, JSON):

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Configure a URL da API em `lib/core/services/service_locator.dart`:

```dart
baseUrl: 'http://SEU_IP:5000/api',
```

5. Execute o app:

```bash
flutter run
```

## 📦 Dependências Principais

- **flutter_modular**: Roteamento e DI modular
- **get_it**: Service Locator
- **mobx + flutter_mobx**: Gerenciamento de estado
- **dio + retrofit**: Cliente HTTP
- **flutter_secure_storage**: Armazenamento seguro de tokens
- **shared_preferences**: Preferências locais

## 🔐 Autenticação

O app utiliza JWT para autenticação:
- Token armazenado de forma segura com `flutter_secure_storage`
- Interceptor Dio injeta automaticamente o token nas requisições
- AuthGuard protege rotas que requerem autenticação
- Redirecionamento automático para login em caso de sessão expirada

## 🛣️ Rotas

- `/` - Login/Cadastro
- `/home/` - Página inicial (protegida)
- `/home/videos` - Lista de vídeos (protegida)
- `/home/upload` - Upload de vídeos (protegida)
- `/home/payment` - Pagamentos (protegida)

## 🎯 Funcionalidades

### Implementadas
- ✅ Login e cadastro de usuários
- ✅ Autenticação JWT
- ✅ Navegação com sidebar
- ✅ Página Home com hero section
- ✅ Página de Vídeos (placeholder)
- ✅ Página de Upload (placeholder)
- ✅ Página de Pagamento (placeholder)
- ✅ Logout

### Em Desenvolvimento
- 🔄 Player de vídeo
- 🔄 Upload de arquivos
- 🔄 Integração com gateway de pagamento
- 🔄 Perfil do usuário
- 🔄 Busca e filtros

## 🧪 Testes

```bash
flutter test
```

## 📱 Build

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 👥 Equipe

Desenvolvido como parte do projeto WakeUpNow.

## 📄 Licença

Este projeto é privado e confidencial.
