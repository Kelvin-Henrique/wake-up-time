# Arquitetura do WakeUpNow Flutter

## 📐 Visão Geral

O aplicativo WakeUpNow Flutter foi desenvolvido seguindo princípios de Clean Architecture, separando responsabilidades em camadas distintas e utilizando padrões modernos de desenvolvimento Flutter.

## 🏗️ Camadas da Arquitetura

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI, Pages, Widgets, Controllers)      │
└───────────────┬─────────────────────────┘
                │
┌───────────────▼─────────────────────────┐
│           Domain Layer                   │
│      (Models, DTOs, Entities)           │
└───────────────┬─────────────────────────┘
                │
┌───────────────▼─────────────────────────┐
│            Data Layer                    │
│  (Repositories, Services, Network)      │
└─────────────────────────────────────────┘
```

### 1. **Presentation Layer** (`lib/presentation/`)

Responsável pela interface do usuário e interação.

#### Controllers
- Utilizam **MobX** para gerenciamento de estado reativo
- Contêm a lógica de apresentação e orquestração
- Fazem a ponte entre UI e Data Layer
- Exemplos: `AuthController`, `HomeController`

```dart
@observable
UserModel? user;

@action
Future<void> login(String email, String senha) async {
  isLoading = true;
  try {
    final response = await _authRepository.login(email, senha);
    user = response.user;
  } finally {
    isLoading = false;
  }
}
```

#### Pages
- Telas completas do aplicativo
- Utilizam Observer do MobX para reatividade
- Injetam controllers via GetIt
- Estrutura modular por feature

#### Widgets
- Componentes reutilizáveis
- Widgets customizados que seguem o design system
- Exemplos: `CustomButton`, `CustomTextField`, `AppSidebar`

### 2. **Domain Layer** (`lib/domain/`)

Contém as entidades de negócio e contratos.

#### Models
- Representam entidades do domínio
- Imutáveis quando possível
- Podem conter lógica de negócio
- Exemplo: `UserModel`

#### DTOs (Data Transfer Objects)
- Objetos para transferência de dados entre camadas
- Mapeamento JSON com `json_serializable`
- Separados em Request e Response
- Exemplos: `LoginRequestDto`, `AuthResponseDto`

### 3. **Data Layer** (`lib/data/`)

Responsável por buscar e persistir dados.

#### Repositories
- Implementam a lógica de acesso a dados
- Abstraem a fonte de dados (API, Local Storage, etc.)
- Tratam erros e transformam dados
- Exemplo: `AuthRepository`

#### Services
- **API Service**: Cliente HTTP com Retrofit
- Define endpoints de forma type-safe
- Utiliza Dio como cliente HTTP base

```dart
@RestApi(baseUrl: '/api')
abstract class ApiService {
  @POST('/auth/login')
  Future<AuthResponseDto> login(@Body() LoginRequestDto request);
}
```

#### Network
- **DioClient**: Configuração centralizada do Dio
- Interceptors para token JWT
- Logging de requisições
- Tratamento de erros HTTP

## 🔧 Padrões Utilizados

### 1. Service Locator (GetIt)

Gerenciamento de dependências global e sem contexto.

```dart
final getIt = GetIt.instance;

// Registro
getIt.registerLazySingleton<AuthRepository>(() => AuthRepository(...));

// Uso
final authRepo = getIt<AuthRepository>();
```

**Vantagens:**
- Acesso sem BuildContext
- Registro centralizado
- Lazy loading eficiente
- Testabilidade

### 2. Flutter Modular

Roteamento e injeção de dependências modular.

```dart
class AppModule extends Module {
  @override
  void routes(r) {
    r.module('/', module: AuthModule());
    r.module('/home', module: HomeModule());
  }
}
```

**Vantagens:**
- Rotas tipadas
- Guards para proteção de rotas
- Modularização por feature
- Transições animadas

### 3. MobX para State Management

Estado reativo com código gerado.

```dart
@observable
bool isLoading = false;

@action
Future<void> loadData() async {
  isLoading = true;
  // ...
  isLoading = false;
}
```

**Vantagens:**
- Boilerplate mínimo
- Reatividade automática
- Performance otimizada
- DevTools integrado

### 4. Repository Pattern

Abstração da fonte de dados.

```dart
class AuthRepository {
  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage;
  
  Future<AuthResponseDto> login(String email, String senha) {
    // Busca dados da API
    // Salva no storage local
    // Retorna resultado
  }
}
```

**Vantagens:**
- Desacoplamento
- Facilita testes
- Troca de fonte de dados transparente
- Single Responsibility

## 🔐 Autenticação e Segurança

### Fluxo de Autenticação

```
Login Page → AuthController → AuthRepository → API Service
     ↓
  Sucesso
     ↓
Token JWT salvo → Secure Storage
     ↓
User Model salvo → Secure Storage
     ↓
Navegação → Home (Protected Route)
```

### Proteção de Rotas

```dart
class AuthGuard extends RouteGuard {
  @override
  FutureOr<bool> canActivate(String path, ModularRoute route) async {
    final isAuth = await authRepository.isAuthenticated();
    return isAuth; // Redireciona para login se false
  }
}
```

### Interceptor JWT

```dart
dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) {
      final token = getToken();
      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      return handler.next(options);
    },
  ),
);
```

## 🎨 Design System

### Tema Centralizado

```dart
class AppTheme {
  static const Color bgPage = Color(0xFF0D0E12);
  static const Color silverLight = Color(0xFFC8C8C8);
  // ...
}
```

### Componentes Consistentes

- **CustomButton**: Botões com estados (loading, outline, etc.)
- **CustomTextField**: Inputs padronizados com validação
- **AppSidebar**: Navegação lateral consistente

## 📱 Navegação

### Estrutura de Rotas

```
/ (Login/Register - Public)
│
└── /home (Protected)
    ├── / (Home Page)
    ├── /videos (Videos Page)
    ├── /upload (Upload Page)
    └── /payment (Payment Page)
```

### Navegação Programática

```dart
// Navigate
Modular.to.navigate('/home/videos');

// Replace
Modular.to.pushReplacementNamed('/');

// Pop
Modular.to.pop();
```

## 🧪 Testabilidade

### Controllers Testáveis

```dart
test('login should set user when successful', () async {
  final controller = AuthController(mockRepository);
  
  await controller.login('test@test.com', 'password');
  
  expect(controller.user, isNotNull);
  expect(controller.isAuthenticated, true);
});
```

### Repositories Mockáveis

```dart
class MockApiService extends Mock implements ApiService {}

final mockService = MockApiService();
when(mockService.login(any)).thenAnswer((_) async => mockAuthResponse);
```

## 🔄 Fluxo de Dados

### Login Flow

```
1. User input → LoginPage
2. Form validation
3. Submit → AuthController.login()
4. Controller → AuthRepository.login()
5. Repository → ApiService.login()
6. API → Backend
7. Response ← Backend
8. Save token ← Repository
9. Update state ← Controller
10. Navigation → HomePage
```

### Observables e Reactions

```dart
// UI observa mudanças
Observer(
  builder: (_) => Text(controller.user?.nome ?? ''),
);

// Reação automática
reaction(
  (_) => controller.isAuthenticated,
  (isAuth) {
    if (isAuth) Modular.to.navigate('/home/');
  },
);
```

## 📦 Code Generation

### Arquivos Gerados

- `*.g.dart`: JSON serialization, Retrofit, MobX
- Gerados via `build_runner`
- Não commitados no Git
- Regenerados a cada build

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🚀 Performance

### Otimizações

1. **Lazy Singletons**: Controllers criados apenas quando necessários
2. **Const Constructors**: Widgets imutáveis para cache
3. **Keys**: Preserve state em rebuilds
4. **Cached Network Images**: Cache de imagens remotas
5. **Debounce**: Evitar requisições desnecessárias

### Build Modes

- **Debug**: DevTools, hot reload, sem otimizações
- **Profile**: Performance profiling
- **Release**: Otimizado, AOT compiled, sem debug

## 📊 Estrutura de Pastas Detalhada

```
lib/
├── core/
│   ├── guards/
│   │   └── auth_guard.dart
│   ├── services/
│   │   └── service_locator.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       ├── validators.dart
│       ├── input_formatters.dart
│       └── password_strength.dart
├── data/
│   ├── network/
│   │   └── dio_client.dart
│   ├── repositories/
│   │   └── auth_repository.dart
│   └── services/
│       ├── api_service.dart
│       └── api_service.g.dart (generated)
├── domain/
│   ├── dto/
│   │   ├── auth_response_dto.dart
│   │   ├── login_request_dto.dart
│   │   └── register_request_dto.dart
│   └── models/
│       └── user_model.dart
├── presentation/
│   ├── controllers/
│   │   ├── auth_controller.dart
│   │   ├── auth_controller.g.dart (generated)
│   │   ├── home_controller.dart
│   │   └── home_controller.g.dart (generated)
│   ├── pages/
│   │   ├── auth/
│   │   │   └── login_page.dart
│   │   ├── home/
│   │   │   └── home_page.dart
│   │   ├── videos/
│   │   │   └── videos_page.dart
│   │   ├── upload/
│   │   │   └── upload_page.dart
│   │   └── payment/
│   │       └── payment_page.dart
│   └── widgets/
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       └── app_sidebar.dart
└── main.dart
```

## 🔗 Integração com Backend

### Endpoints Utilizados

```
POST /api/auth/login
POST /api/auth/register
GET  /api/user/me (futuro)
GET  /api/videos (futuro)
POST /api/videos/upload (futuro)
```

### Formato de Requisição/Resposta

Ver DTOs em `lib/domain/dto/` que definem contratos da API.

## 📝 Boas Práticas

1. **Separação de Responsabilidades**: Cada camada tem seu papel
2. **Imutabilidade**: Prefira objetos imutáveis
3. **Nomenclatura**: Nomes claros e descritivos
4. **Const Constructors**: Use sempre que possível
5. **Type Safety**: Evite dynamic, use tipos explícitos
6. **Error Handling**: Trate erros em todos os níveis
7. **Documentation**: Documente classes e métodos complexos
8. **Git**: Não commite arquivos .g.dart

## 🎯 Próximos Passos

1. Implementar player de vídeo
2. Adicionar upload de arquivos
3. Integração com gateway de pagamento
4. Perfil de usuário editável
5. Sistema de busca e filtros
6. Notificações push
7. Modo offline
8. Testes unitários e de integração
9. CI/CD pipeline
10. Analytics e crash reporting

---

**Mantenedor**: WakeUpNow Team  
**Última atualização**: Fevereiro 2026
