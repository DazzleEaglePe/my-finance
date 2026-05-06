# MisFinanzas Mobile — Especificación Técnica del Proyecto

> **Documento maestro para Antigravity / Claude Code.**
> Este archivo es la fuente única de verdad para la generación, refactor y mantenimiento del proyecto. Todo agente IA que trabaje en este repo debe leerlo completo antes de proponer cambios.

---

## 0. Instrucciones para el Agente IA (Claude Code / Antigravity)

**Forma de trabajar en este repositorio:**

1. Lee este archivo completo antes de cualquier acción.
2. **No tomes decisiones de scope unilateralmente.** Si encuentras ambigüedad, propón 2-3 opciones y espera confirmación.
3. **Respeta la arquitectura definida.** No mezcles capas, no saltes el repository, no llames la API desde la UI.
4. **Convención de commits:** Conventional Commits estricto (`feat:`, `fix:`, `refactor:`, `chore:`, `docs:`, `test:`).
5. **Siempre genera tests** junto con el código de dominio (use cases) y repositorios.
6. **Documenta los `Failure` específicos** que cada use case puede emitir.
7. **No instales librerías nuevas sin justificarlas** contra el stack ya definido en §3.
8. Cuando edites múltiples archivos, devuelve un resumen al final con: archivos creados, archivos modificados, archivos eliminados, comando para correr tests.

---

## 1. Contexto del Proyecto

**Nombre:** MisFinanzas
**Tipo:** Aplicación móvil de finanzas personales y compartidas
**Plataformas:** iOS + Android (Flutter)
**Audiencia inicial:** Perú (PEN). Diseño preparado para multi-moneda futura.
**Modelo de uso:** Online-only en MVP (no offline-first).

**Propuesta de valor:**
Permitir a una persona registrar sus ingresos y gastos (variables y fijos), llevar un calendario de pagos recurrentes, ver dashboards mensuales, y compartir gastos con otros usuarios mediante "espacios de trabajo" (workspaces) — útil para parejas, roommates, viajes en grupo o gastos familiares.

**Diferencial frente a competencia (Splitwise, Fintonic):**
- Workspaces opcionales y aislados (no todo es compartido).
- Distinción explícita entre transacciones **variables** (fecha exacta) y **fijas** (día de vencimiento mensual recurrente).
- Calendario de pagos como checklist mensual.

---

## 2. Glosario

| Término | Definición |
|---|---|
| **Workspace** | Espacio aislado de transacciones. Un usuario tiene un espacio "personal" implícito + N workspaces compartidos. |
| **Transacción Variable** | Movimiento único con una fecha exacta. Ej.: "Cena 12 nov S/ 80". |
| **Transacción Fija** | Plantilla de gasto recurrente con día de vencimiento mensual. Ej.: "Internet, día 5 de cada mes, S/ 120". |
| **Payment** | Materialización de un pago de una Transacción Fija para un mes/año específico. |
| **Split** | Modo de división de un gasto dentro de un workspace: `NONE`, `INDIVIDUAL`, `EQUAL`. |
| **Failure** | Tipo de error tipado del dominio (sealed class). No se lanzan excepciones desde dominio. |

---

## 3. Stack Tecnológico

### 3.1. Mobile (Flutter)

| Concern | Librería | Versión | Razón |
|---|---|---|---|
| Framework | Flutter | 3.24+ | Estable, Material 3, Impeller |
| Lenguaje | Dart | 3.5+ | Records, patterns, sealed classes |
| State management | `flutter_riverpod` + `riverpod_annotation` | ^2.5 | Codegen, AsyncValue, sin BuildContext acoplado |
| Routing | `go_router` | ^14 | Declarativo, deep links, type-safe routes |
| HTTP | `dio` + `retrofit` | ^5 / ^4 | Codegen de clientes, interceptores |
| Modelado inmutable | `freezed` + `json_serializable` | ^2 / ^6 | Unions, equals, copyWith |
| Result/Either | `fpdart` | ^1 | Either<Failure, T> |
| DI | `get_it` + `injectable` | ^7 / ^4 | Codegen, scopes, testabilidad |
| Secure storage | `flutter_secure_storage` | ^9 | Tokens en Keychain/Keystore |
| Settings | `shared_preferences` | ^2 | Preferencias no sensibles |
| Biometría | `local_auth` | ^2 | Face ID / Huella |
| Charts | `fl_chart` | ^0.69 | Pie + line charts del dashboard |
| Imágenes | `cached_network_image` | ^3 | Cache de logos/avatares |
| Forms | `reactive_forms` | ^17 | Forms tipados con validación reactiva |
| Push | `firebase_messaging` + `firebase_core` | ^15 / ^3 | Recordatorios de pagos |
| i18n | `easy_localization` | ^3 | ES + EN |
| Iconos | `lucide_icons` | ^0.4 | Coherente con el resto de tu stack |
| Logger | `logger` | ^2 | Logs estructurados en debug |
| Linting | `very_good_analysis` | ^6 | Reglas estrictas del equipo Very Good Ventures |
| Testing | `mocktail` + `flutter_test` | ^1 | Mocking sin codegen |

### 3.2. Backend (NestJS)

| Concern | Librería | Razón |
|---|---|---|
| Framework | NestJS 10.x | Modular, decorators, ya lo manejas |
| Lenguaje | TypeScript 5.x | — |
| ORM | Prisma 5.x | Migrations limpias, type-safe |
| DB | PostgreSQL 16 | — |
| Auth | `@nestjs/jwt` + `passport-jwt` | Access + Refresh token |
| Hashing | `argon2` | Más seguro que bcrypt en 2026 |
| Validación | `class-validator` + `class-transformer` | DTO validation nativo Nest |
| Mailing | **Resend** + `@react-email/components` | DX moderna, plantillas en JSX |
| OTP | `otplib` o impl custom (6 dígitos, TTL 10min) | — |
| Throttling | `@nestjs/throttler` | Anti-bruteforce en /auth y /otp |
| Logging | `nestjs-pino` | Estructurado JSON |
| API docs | `@nestjs/swagger` | OpenAPI auto-generado |
| Testing | Jest + Supertest | Default Nest |
| Push (server-side) | `firebase-admin` | Envío de FCM |
| Container | Docker | — |
| Process manager | PM2 | Igual que tu setup ECA |
| Reverse proxy | Nginx + Let's Encrypt | Igual que tu setup ECA |

### 3.3. Infraestructura

- **Hosting backend:** VPS (mismo modelo que ECA) → PM2 + Nginx + SSL Let's Encrypt
- **DB:** PostgreSQL 16 en el mismo VPS o managed (Neon / Supabase Postgres) — recomendado managed para evitar dolor de backups
- **Mailing:** Resend (plan free hasta 3K/mes alcanza para MVP)
- **Push:** Firebase Cloud Messaging (gratis)
- **CI/CD:** GitHub Actions
- **Distribución mobile:** TestFlight (iOS) + Internal Testing track (Google Play)

---

## 4. Arquitectura

### 4.1. Mobile — Clean Architecture (3 capas + core)

```
lib/
├── main.dart
├── app/
│   ├── app.dart                     # Root MaterialApp.router
│   ├── router.dart                  # GoRouter config + redirect auth
│   └── theme/                       # Material 3 themes (light/dark)
├── core/
│   ├── config/                      # Env, flavors
│   ├── error/                       # Failure sealed classes
│   ├── network/                     # Dio setup, interceptors (auth, logging, error mapper)
│   ├── storage/                     # SecureStorage abstraction
│   ├── utils/                       # Formatters, validators, extensions
│   ├── constants/                   # API paths, durations
│   └── di/                          # GetIt + Injectable config
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/         # AuthRemoteDataSource (Retrofit)
│   │   │   ├── dtos/                # LoginRequestDto, LoginResponseDto
│   │   │   ├── mappers/             # DTO <-> Entity
│   │   │   └── repositories/        # AuthRepositoryImpl
│   │   ├── domain/
│   │   │   ├── entities/            # User, Session
│   │   │   ├── repositories/        # AuthRepository (abstract)
│   │   │   └── usecases/            # LoginUseCase, RegisterUseCase, ...
│   │   └── presentation/
│   │       ├── controllers/         # Riverpod notifiers (AsyncNotifier)
│   │       ├── screens/             # LoginScreen, RegisterScreen, OtpScreen
│   │       └── widgets/             # AuthForm, OtpInput
│   ├── workspaces/
│   ├── categories/
│   ├── transactions/
│   ├── calendar/
│   └── dashboard/
└── shared/
    ├── widgets/                     # Botones, modals, loaders globales
    └── extensions/
```

**Reglas inquebrantables:**

- **Domain no importa nada de data ni de presentation.** Es Dart puro.
- **Data depende solo de domain** (implementa sus interfaces).
- **Presentation depende solo de domain** (consume use cases vía Riverpod).
- **Comunicación entre features:** solo a través de domain (eventos o use cases compartidos en `core/`).

### 4.2. Backend — Modular (NestJS)

```
src/
├── main.ts
├── app.module.ts
├── prisma/
│   ├── schema.prisma
│   ├── migrations/
│   └── seed.ts
├── common/
│   ├── decorators/                  # @CurrentUser(), @Public()
│   ├── filters/                     # HttpExceptionFilter, PrismaExceptionFilter
│   ├── guards/                      # JwtAuthGuard, WorkspaceMemberGuard
│   ├── interceptors/                # LoggingInterceptor, TimeoutInterceptor
│   ├── pipes/                       # ZodValidationPipe (opcional)
│   └── dtos/                        # PaginationDto, common
├── config/
│   ├── env.validation.ts            # Joi schema de envs
│   ├── jwt.config.ts
│   └── mail.config.ts
├── modules/
│   ├── auth/
│   │   ├── auth.module.ts
│   │   ├── auth.controller.ts
│   │   ├── auth.service.ts
│   │   ├── strategies/              # JwtStrategy, JwtRefreshStrategy
│   │   ├── dtos/
│   │   └── auth.service.spec.ts
│   ├── users/
│   ├── workspaces/
│   ├── categories/
│   ├── transactions/
│   ├── payments/
│   ├── dashboard/
│   ├── notifications/               # Push scheduler (cron)
│   └── mail/                        # Templates Resend
└── shared/
    └── prisma/                      # PrismaService
```

---

## 5. Patrones de Diseño Aplicados

### 5.1. Mobile

| Patrón | Dónde | Por qué |
|---|---|---|
| **Repository** | `data/repositories/*` | Abstrae fuente de datos del dominio |
| **Use Case** | `domain/usecases/*` | Encapsula reglas de negocio, una clase = una intención |
| **DTO + Mapper** | `data/dtos`, `data/mappers` | Aísla cambios de API sin tocar dominio |
| **Either/Failure** | Retorno de use cases y repos | `Either<Failure, T>`. No se lanzan excepciones |
| **Provider/Notifier (Riverpod)** | `presentation/controllers` | Estado reactivo, AsyncValue para operaciones async |
| **Dependency Injection** | GetIt + Injectable | Test-friendly, desacoplado |
| **Adapter** | Interceptores Dio | Adapta errores HTTP → Failures |

### 5.2. Backend

| Patrón | Dónde | Por qué |
|---|---|---|
| **Module** | `modules/*` | Encapsulación nativa de NestJS |
| **Service Layer** | `*.service.ts` | Lógica de negocio fuera del controller |
| **Repository (vía Prisma)** | Inyección de PrismaService | Acceso a DB tipado |
| **DTO** | `dtos/*.dto.ts` | Validación con class-validator |
| **Guard** | `JwtAuthGuard`, `WorkspaceMemberGuard` | Auth + autorización por workspace |
| **Strategy (Passport)** | `strategies/*` | JWT access + refresh |
| **Filter** | Exception filters globales | Errores consistentes en JSON |
| **Decorator** | `@CurrentUser()` | DRY para extraer usuario del request |
| **Interceptor** | Logging | Trazabilidad |

---

## 6. Modelo de Datos (Prisma Schema)

```prisma
// prisma/schema.prisma

generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// ============ AUTH & USERS ============

model User {
  id           String   @id @default(cuid())
  email        String   @unique
  passwordHash String
  name         String
  avatarUrl    String?
  createdAt    DateTime @default(now())
  updatedAt    DateTime @updatedAt

  // Relations
  ownedWorkspaces      Workspace[]            @relation("WorkspaceOwner")
  memberships          WorkspaceMember[]
  invitationsCreated   WorkspaceInvitation[]  @relation("InvitationCreator")
  categories           Category[]
  transactions         Transaction[]          @relation("TransactionOwner")
  responsibleFor       Transaction[]          @relation("TransactionResponsible")
  paymentsRegistered   Payment[]              @relation("PaymentRegistrar")
  refreshTokens        RefreshToken[]
  passwordResetOtps    PasswordResetOtp[]
  pushTokens           PushToken[]

  @@index([email])
}

model RefreshToken {
  id        String    @id @default(cuid())
  userId    String
  user      User      @relation(fields: [userId], references: [id], onDelete: Cascade)
  tokenHash String    @unique
  expiresAt DateTime
  revokedAt DateTime?
  createdAt DateTime  @default(now())

  @@index([userId])
}

model PasswordResetOtp {
  id        String    @id @default(cuid())
  userId    String
  user      User      @relation(fields: [userId], references: [id], onDelete: Cascade)
  codeHash  String    // hash del OTP (no plaintext)
  expiresAt DateTime  // 10 min desde creación
  usedAt    DateTime?
  attempts  Int       @default(0)
  createdAt DateTime  @default(now())

  @@index([userId])
}

model PushToken {
  id        String   @id @default(cuid())
  userId    String
  user      User     @relation(fields: [userId], references: [id], onDelete: Cascade)
  token     String   @unique
  platform  String   // 'ios' | 'android'
  createdAt DateTime @default(now())

  @@index([userId])
}

// ============ WORKSPACES ============

model Workspace {
  id        String   @id @default(cuid())
  name      String
  ownerId   String
  owner     User     @relation("WorkspaceOwner", fields: [ownerId], references: [id])
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  members      WorkspaceMember[]
  invitations  WorkspaceInvitation[]
  transactions Transaction[]

  @@index([ownerId])
}

enum WorkspaceRole {
  OWNER
  MEMBER
}

model WorkspaceMember {
  workspaceId String
  workspace   Workspace     @relation(fields: [workspaceId], references: [id], onDelete: Cascade)
  userId      String
  user        User          @relation(fields: [userId], references: [id], onDelete: Cascade)
  role        WorkspaceRole @default(MEMBER)
  joinedAt    DateTime      @default(now())

  @@id([workspaceId, userId])
  @@index([userId])
}

model WorkspaceInvitation {
  id          String    @id @default(cuid())
  workspaceId String
  workspace   Workspace @relation(fields: [workspaceId], references: [id], onDelete: Cascade)
  token       String    @unique // string aleatorio largo
  createdById String
  createdBy   User      @relation("InvitationCreator", fields: [createdById], references: [id])
  expiresAt   DateTime  // ej. 7 días
  revokedAt   DateTime?
  createdAt   DateTime  @default(now())

  @@index([token])
}

// ============ CATEGORIES & TRANSACTIONS ============

enum CategoryType {
  INCOME
  EXPENSE
}

model Category {
  id        String       @id @default(cuid())
  userId    String
  user      User         @relation(fields: [userId], references: [id], onDelete: Cascade)
  name      String
  icon      String       // identificador del icono (ej. lucide name)
  color     String       // hex
  type      CategoryType
  createdAt DateTime     @default(now())
  updatedAt DateTime     @updatedAt

  transactions Transaction[]

  @@unique([userId, name, type])
  @@index([userId])
}

enum TransactionType {
  INCOME
  EXPENSE
}

enum TransactionNature {
  VARIABLE
  FIXED
}

enum SplitMode {
  NONE
  INDIVIDUAL
  EQUAL
}

model Transaction {
  id              String            @id @default(cuid())
  ownerId         String            // creador
  owner           User              @relation("TransactionOwner", fields: [ownerId], references: [id])
  workspaceId     String?           // null = personal
  workspace       Workspace?        @relation(fields: [workspaceId], references: [id], onDelete: SetNull)
  categoryId      String
  category        Category          @relation(fields: [categoryId], references: [id])
  type            TransactionType
  nature          TransactionNature
  amount          Decimal           @db.Decimal(14, 2)
  currency        String            @default("PEN")
  date            DateTime?         // requerido si nature = VARIABLE
  dueDay          Int?              // 1..31, requerido si nature = FIXED
  notes           String?
  splitMode       SplitMode         @default(NONE)
  responsibleId   String?           // requerido si splitMode = INDIVIDUAL
  responsible     User?             @relation("TransactionResponsible", fields: [responsibleId], references: [id])
  createdAt       DateTime          @default(now())
  updatedAt       DateTime          @updatedAt
  deletedAt       DateTime?         // soft delete

  payments Payment[]

  @@index([ownerId])
  @@index([workspaceId])
  @@index([categoryId])
  @@index([date])
}

model Payment {
  id            String      @id @default(cuid())
  transactionId String
  transaction   Transaction @relation(fields: [transactionId], references: [id], onDelete: Cascade)
  year          Int
  month         Int         // 1..12
  paidAt        DateTime    @default(now())
  paidByUserId  String
  paidBy        User        @relation("PaymentRegistrar", fields: [paidByUserId], references: [id])

  @@unique([transactionId, year, month])
  @@index([transactionId])
}
```

**Decisiones del modelo (justificadas):**

- **Soft delete en `Transaction`** (`deletedAt`): para no perder histórico cuando un miembro borra un gasto compartido.
- **`workspaceId` nullable** en `Transaction`: representa el workspace personal implícito.
- **`responsibleId` separado de `ownerId`**: el creador no necesariamente es el responsable de pagar.
- **`Payment` con unique `(transactionId, year, month)`**: previene marcar el mismo gasto dos veces el mismo mes.
- **OTP hasheado**: nunca guardar el código en plaintext.
- **`tokenHash` en RefreshToken**: igual, nunca plaintext.
- **Decimal(14,2)**: evita errores de float en montos.

---

## 7. Contratos de API (REST)

**Base URL:** `https://api.misfinanzas.app/v1`
**Auth:** `Authorization: Bearer <accessToken>`
**Content-Type:** `application/json`

### 7.1. Auth

| Method | Endpoint | Body | Response | Notas |
|---|---|---|---|---|
| POST | `/auth/register` | `{email, password, name}` | `{user, accessToken, refreshToken}` | argon2, valida email único |
| POST | `/auth/login` | `{email, password}` | `{user, accessToken, refreshToken}` | throttle 5/min |
| POST | `/auth/refresh` | `{refreshToken}` | `{accessToken, refreshToken}` | rota refresh |
| POST | `/auth/logout` | `{refreshToken}` | `204` | revoca refresh |
| POST | `/auth/password/forgot` | `{email}` | `204` | envía OTP por email; throttle 3/hora |
| POST | `/auth/password/verify-otp` | `{email, code}` | `{resetToken}` | resetToken JWT corto (15min) |
| POST | `/auth/password/reset` | `{resetToken, newPassword}` | `204` | invalida todos los refreshTokens |
| GET | `/auth/me` | — | `{user}` | |

### 7.2. Workspaces

| Method | Endpoint | Body | Response |
|---|---|---|---|
| GET | `/workspaces` | — | `Workspace[]` |
| POST | `/workspaces` | `{name}` | `Workspace` |
| GET | `/workspaces/:id` | — | `Workspace + members[]` |
| PATCH | `/workspaces/:id` | `{name}` | `Workspace` (solo owner) |
| DELETE | `/workspaces/:id` | — | `204` (solo owner) |
| GET | `/workspaces/:id/members` | — | `Member[]` |
| DELETE | `/workspaces/:id/members/:userId` | — | `204` (owner o uno mismo) |
| POST | `/workspaces/:id/invitations` | `{}` | `{token, expiresAt, joinUrl}` |
| GET | `/workspaces/:id/invitations` | — | `Invitation[]` |
| DELETE | `/workspaces/:id/invitations/:invId` | — | `204` (revoca) |
| GET | `/invitations/:token/preview` | — | `{workspaceName, ownerName, memberCount}` (público) |
| POST | `/invitations/:token/accept` | — | `Workspace` (auth required) |

### 7.3. Categories

| Method | Endpoint | Body | Response |
|---|---|---|---|
| GET | `/categories` | — | `Category[]` |
| POST | `/categories` | `{name, icon, color, type}` | `Category` |
| PATCH | `/categories/:id` | `{name?, icon?, color?}` | `Category` |
| DELETE | `/categories/:id` | — | `204` (rechaza si tiene transacciones) |

### 7.4. Transactions

| Method | Endpoint | Query / Body | Response |
|---|---|---|---|
| GET | `/transactions` | `?workspaceId=&month=&year=&type=&nature=` | `Transaction[]` |
| POST | `/transactions` | DTO completo | `Transaction` |
| GET | `/transactions/:id` | — | `Transaction` |
| PATCH | `/transactions/:id` | partial DTO | `Transaction` |
| DELETE | `/transactions/:id` | — | `204` (soft delete) |

### 7.5. Payments (Calendario)

| Method | Endpoint | Body | Response |
|---|---|---|---|
| GET | `/payments` | `?workspaceId=&month=&year=` | `Payment[]` |
| POST | `/payments` | `{transactionId, year, month}` | `Payment` |
| GET | `/transactions/:id/payments` | — | `Payment[]` (histórico) |
| DELETE | `/payments/:id` | — | `204` (deshacer pago) |

### 7.6. Dashboard

| Method | Endpoint | Query | Response |
|---|---|---|---|
| GET | `/dashboard/summary` | `?workspaceId=&month=&year=` | `{totalIncome, totalExpense, balance}` |
| GET | `/dashboard/by-category` | `?workspaceId=&month=&year=&type=` | `[{categoryId, categoryName, color, total, percentage}]` |
| GET | `/dashboard/yearly-trend` | `?workspaceId=&year=` | `[{month, income, expense}]` |
| GET | `/dashboard/upcoming` | `?workspaceId=` | `Transaction[]` (fijos no pagados, ordenados por dueDay) |

### 7.7. Formato de errores

```json
{
  "statusCode": 400,
  "code": "VALIDATION_ERROR",
  "message": "Validation failed",
  "details": [
    { "field": "email", "error": "must be a valid email" }
  ],
  "timestamp": "2026-05-04T12:00:00.000Z",
  "path": "/v1/auth/register"
}
```

---

## 8. State Management (Riverpod) — Convenciones

- Usar `@riverpod` (codegen) en lugar de StateProvider/StateNotifierProvider manuales.
- Para operaciones async: `AsyncNotifier` + `AsyncValue<T>`.
- Para datos derivados: providers `Provider` simples que dependan de otros.
- **Nunca** acceder a `BuildContext` desde un provider.
- Los notifiers **invocan use cases**, nunca hacen fetch directo.
- Refrescar lista tras mutación: `ref.invalidate(transactionsListProvider)`.

**Ejemplo canónico:**

```dart
@riverpod
class TransactionsList extends _$TransactionsList {
  @override
  Future<List<Transaction>> build({
    required int month,
    required int year,
    String? workspaceId,
  }) async {
    final useCase = ref.read(getTransactionsUseCaseProvider);
    final result = await useCase(
      GetTransactionsParams(month: month, year: year, workspaceId: workspaceId),
    );
    return result.fold((failure) => throw failure, (txs) => txs);
  }

  Future<void> create(CreateTransactionInput input) async {
    state = const AsyncLoading();
    final useCase = ref.read(createTransactionUseCaseProvider);
    final result = await useCase(input);
    result.fold(
      (failure) => state = AsyncError(failure, StackTrace.current),
      (_) => ref.invalidateSelf(),
    );
  }
}
```

---

## 9. Routing (GoRouter)

Estructura propuesta:

```
/                                  → Splash → redirect según auth
/login
/register
/forgot-password
/forgot-password/otp
/forgot-password/reset
/home                              → Shell con bottom nav
  /dashboard
  /transactions
  /calendar
  /workspaces
  /profile
/transactions/new
/transactions/:id
/transactions/:id/edit
/categories
/categories/new
/workspaces/new
/workspaces/:id
/workspaces/:id/members
/workspaces/:id/invitations
/invite/:token                     → Deep link de invitación (público con redirect a auth si falta)
/settings
/settings/security
```

- **Deep linking:** `misfinanzas://invite/:token` + Universal/App Links.
- **Redirect global** en GoRouter: si no hay `accessToken` válido y la ruta no es pública, ir a `/login`.

---

## 10. Edge Cases y Decisiones de Negocio

Los siguientes casos no estaban resueltos en el documento original. Se documentan aquí las decisiones tomadas:

1. **Materialización retroactiva de Fijos:**
   Un Fijo creado el día 20 con `dueDay = 5` **NO** muestra el mes en curso como pendiente. Se considera "comienza el próximo ciclo". Si el usuario quiere registrarlo, puede crear un Payment manual con la fecha pasada.

2. **Edición de Transaction con Payments registrados:**
   Permitida, pero advertir en UI. El histórico de Payments mantiene el monto que tenía al momento del pago (snapshot — añadir `amountSnapshot` a `Payment` en v1.1 si se prioriza auditoría).

3. **Borrar Transaction con Payments:**
   Soft delete (`deletedAt`). Los Payments siguen existiendo pero no aparecen en cálculos de meses futuros.

4. **Miembro abandona workspace:**
   Sus transacciones creadas permanecen en el workspace. Su responsabilidad en gastos `INDIVIDUAL` se mantiene atribuida (con su nombre) pero el usuario es marcado como "ex-miembro" en UI.

5. **Owner abandona workspace:**
   No permitido. Debe transferir ownership o eliminar el workspace.

6. **Monto en split EQUAL:**
   Se calcula en backend al momento de la query del dashboard según `members.length` actual. **No se persiste** la división en una tabla separada en MVP. Limitación conocida: cambia retroactivamente si entran/salen miembros. Se rediseña en v1.1 con tabla `TransactionShare` si se requiere liquidación.

7. **Liquidación entre miembros (quién le debe a quién):**
   **Fuera de MVP.** El doc original no lo pedía. Se modelará en v1.1.

8. **Multi-moneda:**
   El campo `currency` existe en DB pero MVP solo soporta PEN en UI. Preparado para futuro.

9. **Zona horaria:**
   Backend almacena timestamps en UTC. `dueDay` es un entero 1-31 sin TZ. Cliente resuelve "este mes está pendiente" usando hora local del dispositivo.

10. **OTP brute force:**
    Máximo 5 intentos por OTP. Tras superar, invalidar y exigir nuevo.

11. **Refresh token rotation:**
    Cada refresh genera uno nuevo y revoca el anterior. Reuso de refresh token revocado → revocar TODA la familia (sospecha de robo).

12. **Push para gastos próximos:**
    Job programado diario a las 9:00 (TZ del usuario, almacenada en `User.timezone` — añadir en v1.1) que envía push si tiene fijos no pagados con `dueDay` en próximos 3 días. **Out of MVP**, planificado para Sprint 7.

---

## 11. Seguridad

**Mobile:**
- Tokens en `flutter_secure_storage` (Keychain iOS / Keystore Android).
- Biometric lock opcional (toggle en Settings) usando `local_auth` antes de mostrar la UI principal.
- Certificate pinning para el dominio del backend (Dio interceptor con `badCertificateCallback`).
- Ofuscación de Dart en release (`flutter build --obfuscate --split-debug-info`).
- Banderas de pantalla: `FLAG_SECURE` en Android para evitar screenshots en pantallas sensibles (login, OTP).

**Backend:**
- Argon2id para passwords (memoryCost ≥ 64MB).
- JWT access token: 15 min. Refresh token: 30 días, rotación obligatoria.
- Rate limiting global + más estricto en `/auth/*`.
- CORS restringido a dominios conocidos (en mobile no aplica, pero se deja configurado).
- Helmet equivalente en NestJS.
- Validación estricta de body con `class-validator` + `whitelist: true` + `forbidNonWhitelisted: true`.
- Logs sin PII en producción (filtrar email, password, tokens).
- Variables de entorno gestionadas con dotenv + validadas con Joi al boot.

---

## 12. Roadmap MVP (8 sprints, ~2 meses)

| Sprint | Foco | Entregables |
|---|---|---|
| **1** | Setup + Auth | Repos creados (mobile + backend), CI/CD básico, registro/login/logout funcional, OTP password reset E2E |
| **2** | Categorías + Transacciones (personal) | CRUD de categorías. CRUD de transacciones variables y fijas en workspace personal |
| **3** | Calendario de Pagos | Listar fijos pendientes del mes. Marcar/desmarcar pagos. Histórico por transacción |
| **4** | Dashboard | Summary mensual, gráfico por categoría (fl_chart), tendencia anual, upcoming |
| **5** | Workspaces + Invitaciones | Crear workspace, generar/aceptar/revocar invitaciones, deep linking, listar miembros |
| **6** | Splits básicos | `INDIVIDUAL` + `EQUAL`, ajustes en dashboard de workspace |
| **7** | Polish + Push + Biometría | Push de recordatorios, biometric lock, animaciones, dark mode, i18n ES/EN |
| **8** | QA + Beta + Release | Bugfixes, TestFlight + Internal Testing, store assets, soft launch |

**Definition of Done por sprint:**
- Todos los use cases con tests unitarios.
- Endpoints con tests E2E (happy path + 1 error).
- Cero warnings del linter.
- Smoke test manual en iOS + Android.

---

## 13. Convenciones de Código

### 13.1. Dart / Flutter

- Archivos: `snake_case.dart`. Clases: `PascalCase`. Variables/funciones: `camelCase`.
- Un widget público por archivo. Privados (`_Foo`) pueden compartir archivo.
- Prefijo `I` para interfaces **NO** se usa (Dart no lo idiomatiza). Las interfaces son clases abstractas.
- `const` siempre que sea posible.
- Imports ordenados: dart → package → relativos. Separados por línea en blanco.
- Nada de `print`. Usar `logger`.

### 13.2. TypeScript / NestJS

- Archivos: `kebab-case.ts` con sufijo del rol (`auth.service.ts`, `create-user.dto.ts`).
- Clases: `PascalCase`. Interfaces: `PascalCase` sin prefijo `I`.
- DTOs siempre con decoradores de class-validator.
- Servicios sin lógica de HTTP. Controllers sin lógica de negocio.
- Funciones puras en `utils/`.

### 13.3. Git

- Branches: `main` (prod), `develop` (integración), `feature/*`, `fix/*`, `chore/*`, `release/*`.
- Conventional Commits estricto: `feat(auth): add OTP verification`.
- PRs requieren: descripción, screenshots si toca UI, tests verdes, 1 review.
- Squash merge a `develop`. Merge commit a `main`.

---

## 14. Estrategia de Testing

### 14.1. Mobile

| Capa | Tipo | Cobertura mínima | Herramienta |
|---|---|---|---|
| Domain (use cases) | Unit | 90% | mocktail |
| Data (repos, mappers) | Unit | 80% | mocktail |
| Presentation (notifiers) | Unit | 70% | ProviderContainer + mocktail |
| Widgets críticos | Widget test | flujos golden path | flutter_test |
| E2E | Integration test | login + crear transacción | integration_test |

### 14.2. Backend

| Capa | Tipo | Cobertura mínima |
|---|---|---|
| Services | Unit | 85% |
| Controllers | E2E (Supertest) | 100% endpoints, happy + 1 error c/u |
| Guards / Interceptors | Unit | 90% |

CI bloquea merge si baja cobertura global de 70%.

---

## 15. CI/CD (GitHub Actions)

**Mobile (`.github/workflows/mobile.yml`):**
- On PR: `flutter analyze`, `flutter test`, `dart format --set-exit-if-changed`.
- On push to `main`: build APK release y subir como artifact (releases reales se gestionan manualmente o luego con Codemagic).

**Backend (`.github/workflows/backend.yml`):**
- On PR: lint, test, `prisma migrate diff` para detectar migrations fuera de orden.
- On push to `main`: build Docker image + SSH al VPS + `pm2 reload`.

---

## 16. Variables de Entorno

### 16.1. Mobile (`.env` por flavor)

```
API_BASE_URL=https://api.misfinanzas.app/v1
APP_FLAVOR=production
SENTRY_DSN=...
FIREBASE_PROJECT_ID=...
```

Usar `--dart-define-from-file=.env.production`.

### 16.2. Backend (`.env`)

```
NODE_ENV=production
PORT=4000
DATABASE_URL=postgresql://...
JWT_ACCESS_SECRET=...
JWT_REFRESH_SECRET=...
JWT_ACCESS_TTL=15m
JWT_REFRESH_TTL=30d
RESEND_API_KEY=...
MAIL_FROM=no-reply@misfinanzas.app
FRONTEND_INVITE_URL=https://misfinanzas.app/invite
FCM_SERVICE_ACCOUNT_JSON=...
THROTTLE_TTL=60
THROTTLE_LIMIT=60
```

Validadas con Joi al arrancar la app — si falta una requerida, el proceso muere.

---

## 17. Lo que NO está en MVP (decisión consciente)

- Liquidación de balances tipo Splitwise (quién debe a quién).
- Multi-moneda en UI (la DB ya lo soporta).
- Modo offline.
- Exportar a PDF/Excel.
- Subida de imágenes/recibos a transacciones.
- Roles avanzados en workspace (solo OWNER y MEMBER).
- Subcategorías.
- Presupuestos (budgets) con alertas.
- Recordatorios push (planificado Sprint 7, puede recortarse).
- Onboarding interactivo.
- Sentry / observabilidad (se añade en post-MVP).

---

## 18. Cómo arrancar (para Antigravity / Claude Code)

**Orden sugerido de generación:**

1. **Backend primero, módulo `auth` completo** (DB schema + migrations + endpoints + tests E2E).
2. **Mobile: scaffold del proyecto + `core/` + DI + routing + tema**.
3. **Mobile: feature `auth`** (las 3 capas + integración con backend real).
4. **Backend: módulos `users`, `categories`, `transactions`, `payments`** en ese orden.
5. **Mobile: features correspondientes** en el mismo orden.
6. **Backend: módulos `workspaces` + `invitations`**.
7. **Mobile: feature `workspaces`** + deep linking.
8. **Mobile: feature `dashboard`** consumiendo endpoints ya existentes.

**Comandos de bootstrap esperados:**

```bash
# Backend
pnpm create nest-app misfinanzas-api
cd misfinanzas-api
pnpm add @prisma/client @nestjs/jwt @nestjs/passport passport passport-jwt argon2 \
  class-validator class-transformer @nestjs/throttler @nestjs/swagger nestjs-pino pino-http \
  resend firebase-admin otplib joi
pnpm add -D prisma @types/passport-jwt
npx prisma init

# Mobile
flutter create misfinanzas_app --org app.misfinanzas --platforms ios,android
cd misfinanzas_app
flutter pub add flutter_riverpod riverpod_annotation go_router dio retrofit \
  freezed_annotation json_annotation fpdart get_it injectable \
  flutter_secure_storage shared_preferences local_auth fl_chart \
  cached_network_image reactive_forms firebase_messaging firebase_core \
  easy_localization lucide_icons logger
flutter pub add -d build_runner riverpod_generator freezed json_serializable \
  retrofit_generator injectable_generator very_good_analysis mocktail
```

---

## 19. Referencia rápida de Failures (dominio mobile)

```dart
sealed class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No hay conexión']);
}

class ServerFailure extends Failure {
  final int? statusCode;
  final String code;
  const ServerFailure(super.message, {this.statusCode, this.code = 'UNKNOWN'});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Sesión expirada']);
}

class ValidationFailure extends Failure {
  final Map<String, String> fields;
  const ValidationFailure(super.message, this.fields);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class ConflictFailure extends Failure {
  const ConflictFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Algo salió mal']);
}
```

El interceptor de Dio mapea status HTTP → Failure. La UI hace pattern matching:

```dart
state.when(
  data: (txs) => TransactionList(txs),
  error: (e, _) => switch (e) {
    NetworkFailure() => const NoConnectionView(),
    UnauthorizedFailure() => const _RedirectToLogin(),
    _ => ErrorView(message: (e as Failure).message),
  },
  loading: () => const Loader(),
);
```

---

## 20. Checklist Final de Lectura para el Agente

Antes de generar código, confirma que:

- [ ] Entendiste la separación Variable vs Fijo y por qué `Payment` es entidad separada.
- [ ] Entendiste que un `workspaceId = null` significa "personal".
- [ ] Sabes que `splitMode` solo aplica si hay `workspaceId` no nulo.
- [ ] No vas a usar `dartz` (usar `fpdart`).
- [ ] No vas a usar `bloc` (usar `riverpod`).
- [ ] No vas a usar `bcrypt` (usar `argon2`).
- [ ] Vas a respetar Clean Architecture estrictamente en mobile.
- [ ] Cada use case retorna `Either<Failure, T>`.
- [ ] Vas a generar tests con cada feature.
- [ ] Si encuentras una decisión ambigua, paras y preguntas.

---

**Última actualización:** 2026-05-04
**Autor:** Bruno Velasques
**Versión del documento:** 1.0 (MVP scope)