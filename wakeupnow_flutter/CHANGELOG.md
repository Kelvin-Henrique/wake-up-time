# Changelog - WakeUpNow Flutter

Todas as mudanças importantes neste projeto serão documentadas aqui.

## [1.0.0] - 2026-02-26

### ✨ Criação Inicial do Projeto

#### 🎨 Design System
- Tema escuro com paleta prata/cinza (silver theme)
- Componentes customizados: `CustomButton`, `CustomTextField`
- Sidebar de navegação (`AppSidebar`)
- Background com glows animados
- Tipografia consistente com frontend web

#### 🏗️ Arquitetura
- Clean Architecture implementada
- Flutter Modular para rotas e módulos
- GetIt como Service Locator
- MobX para state management
- Retrofit + Dio para API client
- Repository Pattern

#### 🔐 Autenticação
- Login com email e senha
- Cadastro de novos usuários
- JWT authentication com Secure Storage
- AuthGuard para rotas protegidas
- Interceptor automático para token JWT
- Logout funcional

#### 📱 Páginas Implementadas
- **Login/Cadastro**: Tabs com formulários completos
  - Validação de campos
  - Verificação de força de senha
  - Máscaras para CPF e telefone
  - Checkbox de termos
  
- **Home**: Hero section com estatísticas
  - Saudação personalizada com nome do usuário
  - CTAs para vídeos e upload
  - Cards de features
  - Layout responsivo

- **Vídeos**: Grid de vídeos placeholder
  - Layout em grid
  - Preparado para integração
  
- **Upload**: Área de drag & drop
  - Interface visual para upload
  - Preparado para file picker
  
- **Pagamento**: Cards de planos
  - Plano Mensal e Anual
  - Design de pricing table

#### 🔧 Configuração
- `pubspec.yaml` com todas as dependências
- Service Locator setup
- DioClient com interceptors
- API Service com Retrofit
- AuthRepository completo
- UserRepository base

#### 📦 Controllers (MobX)
- `AuthController`: Login, cadastro, logout, estado de auth
- `HomeController`: Dados do usuário, carregamento

#### 🗂️ Models & DTOs
- `UserModel`: Entidade de usuário
- `AuthResponseDto`: Resposta de autenticação
- `LoginRequestDto`: Requisição de login
- `RegisterRequestDto`: Requisição de cadastro

#### 🛠️ Utils
- `Validators`: Email, senha, CPF, telefone
- `InputFormatters`: Máscaras para inputs
- `PasswordStrength`: Verificador de força de senha

#### 📚 Documentação
- **README.md**: Visão geral completa
- **QUICKSTART.md**: Guia rápido de 5 minutos
- **EXECUTAR.md**: Guia detalhado de execução
- **ARQUITETURA.md**: Documentação técnica completa
- **CHANGELOG.md**: Este arquivo

#### 🚀 Scripts
- `setup.bat`: Setup automático para Windows
- `setup.sh`: Setup automático para Linux/Mac
- `.gitignore`: Ignorar arquivos de build e gerados
- `analysis_options.yaml`: Regras de lint

#### 📁 Estrutura de Pastas
```
lib/
├── core/              # Configurações centralizadas
├── data/              # Camada de dados
├── domain/            # Entidades e DTOs
├── presentation/      # UI e controllers
└── main.dart          # Entry point

assets/
├── images/            # Imagens
└── icons/             # Ícones
```

#### 🔗 Integração Backend
- Endpoints implementados:
  - `POST /api/auth/login`
  - `POST /api/auth/register`
- Modelo de dados compatível com `WakeUpNow.API`
- JWT token persistido com segurança

### 📝 Notas Técnicas

#### Dependências Principais
- `flutter_modular: ^6.3.4` - Rotas e DI
- `get_it: ^7.7.0` - Service Locator
- `mobx: ^2.3.3+2` + `flutter_mobx: ^2.2.1+1` - State
- `dio: ^5.4.3+1` + `retrofit: ^4.1.0` - HTTP
- `flutter_secure_storage: ^9.2.2` - Storage seguro

#### Code Generation
- Requer `build_runner` para gerar:
  - `.g.dart` files (MobX stores)
  - `.g.dart` files (JSON serialization)
  - `.g.dart` files (Retrofit API)

#### Compatibilidade
- Flutter 3.0+
- Dart 3.0+
- Android 5.0+ (API 21+)
- iOS 11.0+

### 🎯 Próximos Passos (Backlog)

#### Versão 1.1.0
- [ ] Implementar player de vídeo
- [ ] Sistema de busca e filtros
- [ ] Lista real de vídeos da API
- [ ] Detalhes do vídeo

#### Versão 1.2.0
- [ ] Upload de vídeos funcional
- [ ] Progress indicator de upload
- [ ] Validação de tipo de arquivo
- [ ] Thumbnail preview

#### Versão 1.3.0
- [ ] Integração com gateway de pagamento
- [ ] Tela de checkout
- [ ] Histórico de pagamentos
- [ ] Status de assinatura

#### Versão 1.4.0
- [ ] Perfil de usuário editável
- [ ] Alterar senha
- [ ] Upload de foto de perfil
- [ ] Configurações do app

#### Versão 2.0.0
- [ ] Modo offline
- [ ] Download de vídeos
- [ ] Notificações push
- [ ] Tema claro/escuro toggle
- [ ] Internacionalização (i18n)

### 🐛 Bugs Conhecidos

Nenhum bug conhecido no momento.

### 🔄 Breaking Changes

Nenhuma.

---

**Mantenedor**: WakeUpNow Team  
**Data de Criação**: 26 de Fevereiro de 2026
