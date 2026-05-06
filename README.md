# MisFinanzas 💚

Aplicación móvil de finanzas personales y compartidas.

## Stack

| Capa | Tecnología |
|---|---|
| Mobile | Flutter 3.x + Dart 3.x |
| Backend | NestJS 10.x + TypeScript |
| Base de datos | PostgreSQL (Neon Serverless) |
| ORM | Prisma 7.x |
| Auth | JWT (Access 15min + Refresh 30d) + Argon2 |
| Estado | Riverpod |
| Routing | GoRouter |

## Estructura

```
myFinances/
├── backend/     → API REST (NestJS)
└── mobile/      → App Flutter (iOS + Android)
```

## Arrancar en desarrollo

### Backend
```bash
cd backend
npm install
# Crear .env con DATABASE_URL de Neon y JWT secrets
npm run start:dev
```

### Mobile
```bash
cd mobile
flutter pub get
open -a Simulator   # iOS Simulator
flutter run
```
