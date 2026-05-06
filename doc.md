# 📊 MisFinanzas — Documento Final de Producto, System Design, UX/UI y Línea Gráfica

## 0. Resumen ejecutivo

**MisFinanzas** es una aplicación mobile-first orientada a ayudar a las personas a tener control de sus pagos, obligaciones recurrentes, movimientos financieros, espacios compartidos y hábitos de organización económica.

El enfoque principal del producto será:

> **Pagos y obligaciones como eje principal**, con una experiencia simple, clara, calmada y confiable.

La propuesta visual elegida utiliza una línea gráfica minimalista con tonos verdes, ilustraciones orgánicas, tarjetas limpias, iconografía lineal y una jerarquía visual enfocada en reducir el estrés financiero del usuario.

---

# 1. Objetivo del producto

MisFinanzas busca que el usuario pueda:

1. Visualizar su estado financiero mensual.
2. Registrar ingresos y gastos.
3. Controlar pagos fijos y obligaciones recurrentes.
4. Marcar pagos como realizados.
5. Consultar movimientos y tendencias.
6. Organizar gastos personales y compartidos mediante espacios de trabajo.
7. Personalizar categorías financieras.
8. Recibir una experiencia clara, ordenada y visualmente tranquila.

---

# 2. Enfoque UX principal

## 2.1. Concepto elegido

La propuesta seleccionada es:

> **Pagos y obligaciones como eje principal**

Esto significa que la experiencia se organiza alrededor de una pregunta central:

> “¿Qué tengo que pagar este mes, cuánto ya pagué y cuánto me queda pendiente?”

## 2.2. Razón del enfoque

Este enfoque es ideal porque:

* El usuario necesita claridad inmediata sobre sus obligaciones.
* Los pagos fijos son recurrentes y requieren seguimiento.
* El calendario financiero se vuelve una herramienta de control diario.
* La app se diferencia de un simple registro de gastos.
* Reduce olvidos, recargos y desorden financiero.

## 2.3. Principios UX

1. **Claridad:** Mostrar solo la información necesaria para decidir.
2. **Control:** El usuario debe sentir que sabe qué está pasando con su dinero.
3. **Calma:** Evitar interfaces agresivas, saturadas o estresantes.
4. **Consistencia:** Patrones visuales y funcionales repetibles.
5. **Acción rápida:** Registrar, marcar y revisar en pocos pasos.
6. **Contexto visible:** Diferenciar finanzas personales y espacios compartidos.

---

# 3. Módulos funcionales principales

## 3.1. Gestión de identidad y seguridad — Auth

Funcionalidades:

* Registro de usuario.
* Inicio de sesión.
* Recuperación de contraseña.
* Solicitud de código OTP al correo.
* Validación de PIN/OTP de 6 dígitos.
* Restablecimiento de contraseña.
* Sesión activa.
* Cierre de sesión.

Pantallas relacionadas:

* Splash.
* Onboarding.
* Login.
* Registro.
* Recuperar contraseña.
* Validar OTP.
* Nueva contraseña.
* Bienvenida / primer paso.

---

## 3.2. Espacios de trabajo — Workspaces

Permite separar y organizar transacciones en diferentes contextos.

Ejemplos:

* Personal.
* Depa.
* Viaje con amigos.
* Familia.
* Proyecto compartido.

Funcionalidades:

* Crear workspace.
* Listar espacios.
* Ver detalle de espacio.
* Consultar balance compartido.
* Gestionar miembros.
* Generar invitación.
* Compartir enlace/token.
* Previsualizar invitación.
* Aceptar invitación.
* Rechazar invitación.
* Revocar enlaces antiguos.
* Registrar gastos compartidos.
* Dividir gastos individualmente o en partes iguales.

---

## 3.3. Categorías financieras

Permite clasificar ingresos y gastos.

Funcionalidades:

* Listar categorías.
* Crear categoría.
* Editar categoría.
* Eliminar categoría.
* Asignar nombre.
* Asignar ícono.
* Asignar color.

Ejemplos de categorías:

* Hogar.
* Transporte.
* Alimentación.
* Servicios.
* Salud.
* Entretenimiento.
* Educación.
* Otros.

---

## 3.4. Gestión de transacciones

Es el núcleo financiero de la app.

Tipos:

* **Ingreso**
* **Gasto**

Naturaleza:

* **Variable:** ocurre una sola vez en una fecha específica.
* **Fijo:** obligación recurrente con día de vencimiento mensual.

Funcionalidades:

* Crear transacción.
* Listar movimientos.
* Ver detalle.
* Editar.
* Eliminar.
* Asignar categoría.
* Asignar espacio.
* Agregar notas.
* Definir fecha.
* Definir día de vencimiento.
* Definir método de pago.
* Definir si es privado o compartido.

---

## 3.5. Calendario financiero y seguimiento de pagos

Funciona como checklist mensual para gastos fijos recurrentes.

Funcionalidades:

* Ver calendario mensual.
* Consultar pagos del mes.
* Ver próximos vencimientos.
* Marcar pago como pagado.
* Registrar entidad `Payment` por mes/año.
* Consultar historial de pagos.
* Deshacer pago.
* Diferenciar estados: pendiente, pagado, vencido y próximo.

---

## 3.6. Dashboard y analíticas

Funcionalidades:

* Resumen mensual.
* Total por pagar.
* Total pagado.
* Total pendiente.
* Balance restante.
* Ingresos del mes.
* Gastos del mes.
* Próximos pagos.
* Distribución por categoría.
* Tendencia anual.
* Insights financieros simples.

---

## 3.7. Perfil, configuración y soporte

Funcionalidades:

* Ver perfil.
* Editar información personal.
* Configurar moneda.
* Configurar idioma.
* Configurar formato de fecha.
* Gestionar categorías.
* Configurar notificaciones.
* Cambiar contraseña.
* Activar biometría.
* Ver sesiones activas.
* Consultar ayuda y soporte.
* Ver acerca de la app.

---

# 4. System Design funcional

## 4.1. Arquitectura recomendada

Para una primera versión, se recomienda trabajar con un **monolito modular**, no con microservicios separados desde el inicio.

## 4.2. Razón

El dominio funcional está altamente conectado:

* Usuarios.
* Workspaces.
* Categorías.
* Transacciones.
* Pagos.
* Analíticas.

Separarlo demasiado pronto puede aumentar la complejidad técnica, afectar la velocidad de desarrollo y complicar la consistencia de datos.

## 4.3. Arquitectura general

```mermaid
flowchart LR
    subgraph Client[Cliente]
        APP[Mobile App / Frontend]
    end

    subgraph Backend[Backend API - Monolito Modular]
        API[REST API]
        Auth[Auth Module]
        Users[Users Module]
        Workspaces[Workspaces Module]
        Categories[Categories Module]
        Transactions[Transactions Module]
        Payments[Payments Module]
        Analytics[Analytics Module]
        Notifications[Notifications Module]
    end

    subgraph Infra[Infraestructura]
        DB[(Database)]
        Cache[(Cache opcional)]
        Email[Email / OTP Provider]
        Logs[Logs / Monitoring]
    end

    APP --> API
    API --> Auth
    API --> Users
    API --> Workspaces
    API --> Categories
    API --> Transactions
    API --> Payments
    API --> Analytics
    API --> Notifications

    Auth --> DB
    Users --> DB
    Workspaces --> DB
    Categories --> DB
    Transactions --> DB
    Payments --> DB
    Analytics --> DB
    Notifications --> DB

    Auth --> Email
    Notifications --> Email
    Analytics --> Cache
    API --> Logs
```

## 4.4. Estructura sugerida del backend

```txt
src/
  auth/
  users/
  workspaces/
  categories/
  transactions/
  payments/
  analytics/
  notifications/
  shared/
    dto/
    guards/
    interceptors/
    decorators/
    utils/
    constants/
```

---

# 5. Modelo conceptual de entidades

```mermaid
erDiagram
    USER ||--o{ WORKSPACE_MEMBER : belongs_to
    WORKSPACE ||--o{ WORKSPACE_MEMBER : has
    WORKSPACE ||--o{ INVITATION : generates
    USER ||--o{ CATEGORY : owns
    USER ||--o{ TRANSACTION : creates
    WORKSPACE ||--o{ TRANSACTION : groups
    CATEGORY ||--o{ TRANSACTION : classifies
    TRANSACTION ||--o{ PAYMENT : has

    USER {
        uuid id
        string name
        string email
        string passwordHash
        datetime createdAt
        datetime updatedAt
    }

    WORKSPACE {
        uuid id
        string name
        string description
        uuid ownerId
        datetime createdAt
        datetime updatedAt
    }

    WORKSPACE_MEMBER {
        uuid id
        uuid workspaceId
        uuid userId
        string role
        datetime joinedAt
    }

    INVITATION {
        uuid id
        uuid workspaceId
        string token
        boolean active
        datetime expiresAt
        datetime createdAt
    }

    CATEGORY {
        uuid id
        uuid userId
        string name
        string icon
        string color
        datetime createdAt
    }

    TRANSACTION {
        uuid id
        uuid userId
        uuid workspaceId
        uuid categoryId
        decimal amount
        string type
        string recurrenceType
        date transactionDate
        int dueDay
        string splitType
        string notes
        datetime createdAt
    }

    PAYMENT {
        uuid id
        uuid transactionId
        int month
        int year
        datetime paidAt
        datetime createdAt
    }
```

---

# 6. Flujos principales

## 6.1. Flujo de autenticación

```mermaid
flowchart TD
    A[Usuario abre la app] --> B{¿Tiene sesión activa?}
    B -- Sí --> C[Dashboard]
    B -- No --> D[Splash / Onboarding]
    D --> E[Login]
    E --> F{¿Tiene cuenta?}
    F -- No --> G[Registro]
    F -- Sí --> H[Ingresar credenciales]
    G --> I[Crear cuenta]
    I --> J[Bienvenida / primer paso]
    H --> K{¿Credenciales válidas?}
    K -- Sí --> C
    K -- No --> L[Mostrar error claro]
    E --> M[Recuperar contraseña]
    M --> N[Solicitar correo]
    N --> O[Enviar OTP]
    O --> P[Validar OTP]
    P --> Q[Nueva contraseña]
    Q --> E
```

---

## 6.2. Flujo de pago fijo mensual

```mermaid
sequenceDiagram
    participant U as Usuario
    participant APP as App
    participant API as API
    participant DB as Base de Datos

    U->>APP: Abre Inicio o Calendario
    APP->>API: Solicita pagos fijos pendientes del mes
    API->>DB: Consulta transacciones fijas sin Payment del periodo
    DB-->>API: Retorna obligaciones pendientes
    API-->>APP: Lista próximos pagos
    APP-->>U: Muestra obligaciones pendientes
    U->>APP: Marca pago como pagado
    APP->>API: Registra Payment mes/año
    API->>DB: Guarda pago realizado
    DB-->>API: OK
    API-->>APP: Confirmación
    APP-->>U: Actualiza progreso y balance
```

---

## 6.3. Flujo de crear transacción

```mermaid
flowchart TD
    A[Usuario toca agregar] --> B[Selecciona tipo]
    B --> C{Ingreso o Gasto}
    C --> D[Ingresa monto]
    D --> E[Selecciona categoría]
    E --> F[Selecciona fecha]
    F --> G[Define naturaleza]
    G --> H{¿Fijo o variable?}
    H -- Variable --> I[Usa fecha específica]
    H -- Fijo --> J[Define día de vencimiento mensual]
    I --> K[Selecciona espacio]
    J --> K
    K --> L{¿Espacio compartido?}
    L -- No --> M[Guardar como privado]
    L -- Sí --> N[Seleccionar tipo de división]
    N --> O[Guardar gasto compartido]
```

---

## 6.4. Flujo de workspace e invitación

```mermaid
flowchart TD
    A[Usuario crea Workspace] --> B[Genera enlace de invitación]
    B --> C[Comparte enlace]
    C --> D[Invitado abre enlace]
    D --> E{¿Tiene sesión?}
    E -- No --> F[Login o registro]
    E -- Sí --> G[Preview del Workspace]
    F --> G
    G --> H{¿Acepta invitación?}
    H -- No --> I[Rechaza invitación]
    H -- Sí --> J[Validar token]
    J --> K{¿Token activo?}
    K -- No --> L[Mostrar invitación expirada]
    K -- Sí --> M[Agregar miembro]
    M --> N[Mostrar Workspace]
```

---

## 6.5. Ciclo de vida de una transacción

```mermaid
stateDiagram-v2
    [*] --> Creacion: Usuario crea transacción
    Creacion --> Variable: Gasto único / ingreso único
    Creacion --> Fijo: Gasto recurrente mensual

    Variable --> Dashboard: Impacta en balance del mes
    Fijo --> Calendario: Aparece como pendiente cada mes
    Calendario --> Pagado: Usuario registra Payment
    Pagado --> Dashboard: Impacta en progreso mensual
    Pagado --> Historial: Se guarda cumplimiento
```

---

# 7. Arquitectura de información UX

## 7.1. Navegación principal recomendada

```txt
[Inicio] [Pagos] [Movimientos] [Calendario] [Más]
```

## 7.2. Razón de esta navegación

Se prioriza **Pagos** como segundo tab porque es el núcleo de la propuesta seleccionada.

* **Inicio:** resumen mensual.
* **Pagos:** obligaciones recurrentes.
* **Movimientos:** ingresos y gastos.
* **Calendario:** planificación mensual.
* **Más:** espacios, perfil, categorías, configuración y soporte.

## 7.3. Navegación secundaria dentro de Más

```txt
Más
 ├─ Espacios
 ├─ Categorías
 ├─ Perfil
 ├─ Ajustes y seguridad
 ├─ Notificaciones
 ├─ Ayuda y soporte
 └─ Acerca de MisFinanzas
```

---

# 8. Inventario completo de pantallas

## 8.1. Acceso y autenticación

1. Splash.
2. Onboarding.
3. Login.
4. Registro.
5. Recuperar contraseña.
6. Validar OTP.
7. Nueva contraseña.
8. Bienvenida / primer paso.

## 8.2. Pantallas principales

9. Inicio / Dashboard mensual.
10. Pagos.
11. Movimientos.
12. Calendario.
13. Espacios.
14. Perfil.

## 8.3. Pagos y movimientos

15. Detalle de pago.
16. Historial de pagos.
17. Confirmación de pago.
18. Todos los pagos del mes.
19. Detalle de transacción.
20. Editar transacción.
21. Nueva transacción.
22. Analíticas mensuales.
23. Tendencia anual.

## 8.4. Workspaces y colaboración

24. Lista de espacios.
25. Crear espacio.
26. Detalle de espacio.
27. Miembros del espacio.
28. Invitación generada.
29. Unirse a espacio.
30. Nuevo gasto compartido.
31. División del gasto.

## 8.5. Configuración, personalización y soporte

32. Categorías.
33. Nueva categoría.
34. Perfil detallado.
35. Ajustes y seguridad.
36. Notificaciones.
37. Estado vacío.
38. Sin resultados.
39. Ayuda y soporte.

---

# 9. Línea gráfica

## 9.1. Concepto visual

MisFinanzas utilizará una identidad visual:

* Minimalista.
* Humana.
* Serena.
* Orgánica.
* Confiable.
* Financiera, pero no fría.

La experiencia debe sentirse como una herramienta que acompaña al usuario, no como una interfaz bancaria rígida.

## 9.2. Personalidad visual

```txt
Simple. Claro. En control.
```

## 9.3. Valores visuales

| Valor        | Aplicación visual                                         |
| ------------ | --------------------------------------------------------- |
| Claridad     | Jerarquía limpia, textos breves y estructura ordenada     |
| Control      | KPIs visibles, estados claros y progreso mensual          |
| Calma        | Fondos suaves, verdes naturales e ilustraciones orgánicas |
| Confianza    | Cards limpias, iconografía consistente y mensajes seguros |
| Consistencia | Mismos patrones para botones, listas, chips y estados     |

---

# 10. Paleta de colores

## 10.1. Colores primarios

| Color             | Hex       | Uso                                                     |
| ----------------- | --------- | ------------------------------------------------------- |
| Verde principal   | `#16A34A` | Botones primarios, estados de éxito, elementos activos  |
| Verde oscuro      | `#0F7A34` | Texto destacado, logo, encabezados fuertes              |
| Verde claro       | `#74C69D` | Apoyos visuales, iconos suaves, backgrounds secundarios |
| Verde suave       | `#DDF1E4` | Fondos de cards suaves, chips positivos                 |
| Verde ultra suave | `#ECF7EF` | Fondos decorativos e ilustraciones                      |

## 10.2. Colores neutros

| Color            | Hex       | Uso                         |
| ---------------- | --------- | --------------------------- |
| Texto principal  | `#0F172A` | Títulos, cifras principales |
| Texto secundario | `#475569` | Descripciones, subtítulos   |
| Texto terciario  | `#64748B` | Labels, fechas, ayudas      |
| Borde            | `#E2E8F0` | Inputs, cards, divisores    |
| Fondo pantalla   | `#F5F7F6` | Fondo general               |
| Fondo superficie | `#FFFFFF` | Cards, modales, formularios |

## 10.3. Colores semánticos

| Estado                 | Hex       | Uso                                       |
| ---------------------- | --------- | ----------------------------------------- |
| Pagado / éxito         | `#16A34A` | Pago completado, confirmación             |
| Pendiente              | `#F6C453` | Pago por realizar                         |
| Vencido / error        | `#EF4444` | Pago vencido, error crítico               |
| Próximo / información  | `#4DA3FF` | Próximo vencimiento, información          |
| Workspace / compartido | `#8B5CF6` | Espacios compartidos y división de gastos |
| Neutral                | `#94A3B8` | Estados inactivos                         |

## 10.4. Gradientes

Uso recomendado solo para cards destacadas.

```css
--gradient-primary: linear-gradient(135deg, #16A34A 0%, #74C69D 100%);
--gradient-soft: linear-gradient(135deg, #DDF1E4 0%, #FFFFFF 100%);
--gradient-workspace: linear-gradient(135deg, #8B5CF6 0%, #C4B5FD 100%);
```

---

# 11. Tipografía

## 11.1. Familia tipográfica recomendada

```txt
Inter
```

Alternativas:

* SF Pro Display / SF Pro Text para entornos iOS.
* Manrope como alternativa moderna.

## 11.2. Escala tipográfica

| Estilo         | Tamaño | Peso | Line-height | Uso                               |
| -------------- | -----: | ---: | ----------: | --------------------------------- |
| Display        |   32px |  600 |        120% | Splash, onboarding, mensajes hero |
| H1             |   24px |  600 |        120% | Títulos principales               |
| H2             |   20px |  600 |        130% | Títulos de sección                |
| H3             |   16px |  600 |        140% | Títulos de cards                  |
| Body           |   14px |  400 |        150% | Texto principal                   |
| Body Medium    |   14px |  500 |        150% | Labels destacados                 |
| Caption        |   12px |  400 |        140% | Ayudas, fechas, metadatos         |
| Caption Medium |   12px |  500 |        140% | Chips, estados                    |
| Button         |   14px |  600 |        100% | Botones                           |
| Amount Large   |   28px |  700 |        120% | Montos principales                |
| Amount Medium  |   20px |  700 |        120% | Montos secundarios                |

## 11.3. Reglas tipográficas

* No usar más de 3 tamaños por pantalla.
* Los montos deben tener mayor peso visual.
* Los textos de ayuda deben ser breves.
* Los títulos deben ser claros y directos.
* Evitar mayúsculas sostenidas en textos largos.

---

# 12. Sistema visual

## 12.1. Espaciado

Escala recomendada:

```txt
4px / 8px / 12px / 16px / 20px / 24px / 32px
```

Uso:

| Espacio | Uso                                   |
| ------: | ------------------------------------- |
|     4px | Separación mínima entre ícono y texto |
|     8px | Separación interna menor              |
|    12px | Separación entre elementos pequeños   |
|    16px | Padding estándar de cards             |
|    20px | Separación entre secciones            |
|    24px | Margen horizontal de pantalla         |
|    32px | Separación entre bloques grandes      |

## 12.2. Bordes

| Elemento          | Radio |
| ----------------- | ----: |
| Inputs            |  12px |
| Cards pequeñas    |  16px |
| Cards principales |  20px |
| Modales           |  24px |
| Botones           |  12px |
| Chips             | 999px |

## 12.3. Sombras

Sombras suaves, no agresivas.

```css
--shadow-card: 0px 4px 16px rgba(15, 23, 42, 0.06);
--shadow-floating: 0px 8px 24px rgba(15, 23, 42, 0.10);
```

## 12.4. Bordes y trazos

```css
--border-default: 1px solid #E2E8F0;
--border-active: 1px solid #16A34A;
```

## 12.5. Iconografía

Estilo recomendado:

* Íconos lineales.
* Bordes redondeados.
* Trazo aproximado de 1.5px a 2px.
* Sin exceso de detalle.
* Uso consistente en toda la app.

Bibliotecas sugeridas:

* Lucide Icons.
* Phosphor Icons.
* SF Symbols si el desarrollo es iOS nativo.

---

# 13. Componentes UI base

## 13.1. Botones

### Botón primario

Uso:

* Guardar.
* Confirmar.
* Marcar como pagado.
* Crear cuenta.
* Iniciar sesión.

Estilo:

```css
background: #16A34A;
color: #FFFFFF;
border-radius: 12px;
height: 48px;
font-size: 14px;
font-weight: 600;
```

### Botón secundario

```css
background: #FFFFFF;
color: #16A34A;
border: 1px solid #16A34A;
border-radius: 12px;
height: 48px;
```

### Botón peligro

Uso:

* Eliminar.
* Rechazar.
* Cancelar acción crítica.

```css
background: #FEE2E2;
color: #EF4444;
```

---

## 13.2. Inputs

Estilo:

```css
height: 44px;
border-radius: 12px;
border: 1px solid #E2E8F0;
background: #FFFFFF;
padding: 0 14px;
font-size: 14px;
```

Estados:

* Default.
* Focus.
* Error.
* Disabled.
* Success.

---

## 13.3. Cards

Tipos:

* Card de resumen mensual.
* Card de pago recurrente.
* Card de movimiento.
* Card de workspace.
* Card de categoría.
* Card informativa.
* Card de estado vacío.

Estilo base:

```css
background: #FFFFFF;
border: 1px solid #E2E8F0;
border-radius: 20px;
box-shadow: 0px 4px 16px rgba(15, 23, 42, 0.06);
padding: 16px;
```

---

## 13.4. Chips de estado

| Estado     | Fondo     | Texto     |
| ---------- | --------- | --------- |
| Pagado     | `#DDF1E4` | `#16A34A` |
| Pendiente  | `#FEF3C7` | `#D97706` |
| Vencido    | `#FEE2E2` | `#EF4444` |
| Próximo    | `#DBEAFE` | `#2563EB` |
| Compartido | `#EDE9FE` | `#8B5CF6` |

---

## 13.5. Bottom Navigation

Items recomendados:

```txt
Inicio | Pagos | Movimientos | Calendario | Más
```

Reglas:

* Máximo 5 ítems.
* Estado activo en verde principal.
* Label visible debajo del ícono.
* Altura aproximada: 64px.
* Íconos lineales.

---

## 13.6. Controles segmentados

Uso:

* Filtros de pagos.
* Filtros de movimientos.
* Tipo de transacción.
* Naturaleza fijo/variable.

Ejemplos:

```txt
Todas | Pendientes | Pagadas | Próximas
```

```txt
Todos | Ingresos | Gastos
```

```txt
Gasto | Ingreso
```

```txt
Fijo | Variable
```

---

# 14. Estados visuales

## 14.1. Pago pendiente

Representa una obligación que todavía no fue pagada.

* Color: ámbar.
* Chip: Pendiente.
* Acción principal: Marcar como pagado.

## 14.2. Pago pagado

Representa un pago cumplido.

* Color: verde.
* Chip: Pagado.
* Puede mostrar fecha de pago.

## 14.3. Pago vencido

Representa una obligación no pagada después de su fecha.

* Color: rojo.
* Chip: Vencido.
* Debe tener mayor prioridad visual.

## 14.4. Pago próximo

Representa una obligación cercana a vencer.

* Color: azul.
* Chip: Próximo.
* Puede mostrar “en 3 días”.

## 14.5. Workspace

Representa contexto compartido.

* Color: morado.
* Chip: Compartido.
* Puede mostrar miembros o avatar group.

---

# 15. Elementos visuales y gráficos

## 15.1. Ilustraciones

Estilo recomendado:

* Ilustraciones humanas simples.
* Formas redondeadas.
* Paleta verde suave.
* Elementos orgánicos como hojas y plantas.
* Personajes con gestos tranquilos.
* Escenas financieras sin parecer bancarias o corporativas rígidas.

Usos:

* Onboarding.
* Splash.
* Estados vacíos.
* Confirmaciones.
* Ayuda y soporte.
* Cards educativas.

## 15.2. Motivos gráficos

Elementos recurrentes:

* Hojas.
* Plantas.
* Monedas.
* Tarjetas.
* Barras de progreso.
* Calendarios.
* Escudos de seguridad.
* Checkmarks.

## 15.3. Gráficos de datos

Tipos sugeridos:

* Donut chart para progreso del mes.
* Barras para tendencias.
* Línea para evolución anual.
* Mini barras en cards de resumen.

Reglas:

* No usar gráficos saturados.
* Máximo 2 gráficos importantes por pantalla.
* Siempre acompañar gráficos con lectura textual.
* Usar verde para positivo y neutros para comparación.

---

# 16. Logo e identidad

## 16.1. Concepto del logo

El logo recomendado combina:

* Una hoja.
* Barras ascendentes.
* Forma orgánica.
* Sensación de crecimiento y control.

## 16.2. Significado

| Elemento     | Significado                              |
| ------------ | ---------------------------------------- |
| Hoja         | Crecimiento, calma, bienestar financiero |
| Barras       | Progreso, control y mejora continua      |
| Verde        | Seguridad, estabilidad y tranquilidad    |
| Forma simple | Cercanía y facilidad de uso              |

## 16.3. Versiones del logo

* Logo horizontal.
* Logo compacto.
* App icon.
* Versión monocromática.
* Versión sobre fondo verde.
* Versión sobre fondo blanco.

## 16.4. Buenas prácticas de uso

* Mantener área de seguridad alrededor del logo.
* No deformar proporciones.
* No aplicar sombras excesivas.
* No cambiar colores institucionales.
* No usar sobre fondos con bajo contraste.
* Mantener tamaño mínimo legible.

## 16.5. Tamaños mínimos recomendados

| Uso             | Tamaño mínimo |
| --------------- | ------------: |
| App icon        |          24px |
| Logo compacto   |          32px |
| Logo horizontal |          80px |
| Splash          |          96px |

---

# 17. Splash, loading y microinteracciones

## 17.1. Splash Screen

La pantalla inicial debe ser limpia y calmada.

Elementos:

* Logo centrado.
* Nombre MisFinanzas.
* Tagline:

```txt
Simple. Claro. En control.
```

* Elementos decorativos suaves: planta, monedas, tarjeta.

## 17.2. Loading recomendado

Opción recomendada:

> **Barras ascendentes animadas**

Razón:

* Refuerza la idea de progreso financiero.
* Es fácil de entender.
* Se alinea con el símbolo del logo.
* Es simple y no distrae.

## 17.3. Alternativas de loading

1. Hoja respirante.
2. Barras ascendentes.
3. Progreso circular con hoja.

## 17.4. Microinteracciones sugeridas

* Al marcar pago como pagado: check animado suave.
* Al guardar transacción: snackbar de confirmación.
* Al cambiar filtros: transición breve.
* Al completar OTP: avance automático.
* Al abrir calendario: resaltado del día actual.
* Al cambiar de tab: estado activo fluido.

---

# 18. Wireframes funcionales base

## 18.1. Inicio / Dashboard mensual

```txt
┌─────────────────────────┐
│ Hola, Laura        🔔   │
│ Resumen de mayo         │
├─────────────────────────┤
│ Total por pagar         │
│ S/ 1,850.00             │
│ Pagado       Pendiente  │
├─────────────────────────┤
│ Progreso del mes        │
│ [Donut 73%]             │
├─────────────────────────┤
│ Próximos vencimientos   │
│ Internet hogar          │
│ Luz                     │
│ Seguro de salud         │
├─────────────────────────┤
│ Inicio Pagos Mov Cal Más│
└─────────────────────────┘
```

## 18.2. Pagos

```txt
┌─────────────────────────┐
│ Pagos              +    │
│ Todas Pendientes Pagadas│
├─────────────────────────┤
│ Obligaciones recurrentes│
│ Internet Hogar          │
│ Luz                     │
│ Seguro de Salud         │
│ Agua                    │
├─────────────────────────┤
│ ¿Quieres programar pago?│
│ [Agregar pago]          │
├─────────────────────────┤
│ Inicio Pagos Mov Cal Más│
└─────────────────────────┘
```

## 18.3. Movimientos

```txt
┌─────────────────────────┐
│ Movimientos        🔍   │
│ Todos Ingresos Gastos   │
├─────────────────────────┤
│ Balance de mayo         │
│ -S/ 820.00              │
├─────────────────────────┤
│ Hoy                     │
│ Sueldo       +S/3650    │
│ Supermercado -S/125     │
│ Transporte   -S/60      │
├─────────────────────────┤
│ Inicio Pagos Mov Cal Más│
└─────────────────────────┘
```

## 18.4. Calendario

```txt
┌─────────────────────────┐
│ Calendario          ⋮   │
│ Mayo 2025               │
├─────────────────────────┤
│ [Calendario mensual]    │
├─────────────────────────┤
│ Próximos vencimientos   │
│ Internet Hogar          │
│ Luz                     │
│ Seguro de Salud         │
│ [Ver todos]             │
├─────────────────────────┤
│ Inicio Pagos Mov Cal Más│
└─────────────────────────┘
```

---

# 19. Buenas prácticas UX/UI por módulo

## 19.1. Auth

* Mostrar formularios simples.
* Usar validación inline.
* El OTP debe tener campos separados.
* Login con Google/Apple como opción secundaria.
* No saturar la pantalla inicial.

## 19.2. Inicio

* Priorizar total por pagar, pagado y pendiente.
* Mostrar próximos vencimientos arriba.
* Evitar demasiados gráficos.
* Usar progreso mensual como motivador.

## 19.3. Pagos

* Estados visibles: pendiente, pagado, vencido y próximo.
* Botón claro para marcar como pagado.
* Historial accesible desde detalle.
* Confirmación visual al pagar.

## 19.4. Movimientos

* Separar ingresos y gastos visualmente.
* El monto debe estar alineado a la derecha.
* Permitir búsqueda y filtros.
* Mantener listas limpias y escaneables.

## 19.5. Calendario

* Resaltar fecha actual.
* Diferenciar días con pagos.
* Mostrar vencimientos próximos debajo.
* Evitar llenar cada día con demasiada información.

## 19.6. Workspaces

* Mostrar siempre miembros y balance compartido.
* Diferenciar visualmente los espacios compartidos.
* La invitación debe mostrar contexto antes de aceptar.
* La división del gasto debe ser clara y editable.

## 19.7. Perfil y configuración

* Agrupar opciones por categoría.
* Evitar listas demasiado largas sin separación.
* Mostrar estados como biometría activada.
* Ayuda y soporte deben ser fáciles de encontrar.

---

# 20. Criterios de aceptación UX

Una pantalla está correctamente diseñada si cumple:

* Tiene una acción principal clara.
* El usuario entiende el estado financiero sin leer demasiado.
* Los montos principales son visibles.
* Los estados tienen color y texto.
* La navegación es consistente.
* No hay exceso de elementos visuales.
* Hay suficiente espacio en blanco.
* Las cards mantienen el mismo estilo.
* Los íconos son consistentes.
* La pantalla tiene un estado vacío o de error definido.

---

# 21. Roadmap visual recomendado

## Fase 1 — Base del producto

* Splash.
* Onboarding.
* Login.
* Registro.
* Inicio.
* Pagos.
* Movimientos.
* Calendario.

## Fase 2 — Control financiero

* Detalle de pago.
* Historial.
* Confirmación.
* Todos los pagos.
* Nueva transacción.
* Detalle de transacción.
* Editar transacción.

## Fase 3 — Colaboración

* Espacios.
* Crear espacio.
* Detalle de espacio.
* Miembros.
* Invitación.
* Unirse a espacio.
* Gasto compartido.
* División de gasto.

## Fase 4 — Personalización y soporte

* Perfil.
* Categorías.
* Nueva categoría.
* Ajustes.
* Notificaciones.
* Estado vacío.
* Sin resultados.
* Ayuda y soporte.

---

# 22. Conclusión

El diseño final de MisFinanzas debe consolidarse como una experiencia de control financiero mensual centrada en pagos y obligaciones.

La app debe sentirse:

* Simple.
* Clara.
* Humana.
* Serena.
* Confiable.
* Visualmente consistente.

La línea gráfica verde, orgánica y minimalista refuerza la idea de bienestar financiero, mientras que la arquitectura funcional permite escalar desde una app personal hacia una experiencia colaborativa mediante Workspaces.

> **MisFinanzas no solo registra dinero: ayuda al usuario a sentirse en control de sus compromisos financieros.**
