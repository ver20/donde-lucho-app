# 🍽️ Donde Lucho App

App de delivery exclusiva para el restaurante **Donde Lucho**.  
Desarrollada con Flutter (iOS + Android) y Node.js + PostgreSQL.

## 📁 Estructura del proyecto

```
donde-lucho-app/
├── frontend/          # App Flutter (iOS + Android)
│   ├── lib/
│   │   ├── screens/   # Pantallas de la app
│   │   │   ├── auth/      # Login y registro
│   │   │   ├── home/      # Pantalla principal
│   │   │   ├── menu/      # Menú y detalle de platos
│   │   │   ├── cart/      # Carrito de compras
│   │   │   ├── order/     # Confirmación de pedido
│   │   │   ├── tracking/  # Seguimiento en tiempo real
│   │   │   ├── history/   # Historial de pedidos
│   │   │   └── profile/   # Perfil del cliente
│   │   ├── widgets/   # Componentes reutilizables
│   │   ├── models/    # Modelos de datos
│   │   ├── services/  # Conexión con la API
│   │   ├── theme/     # Colores y estilos globales
│   │   └── utils/     # Funciones utilitarias
│   └── assets/        # Imágenes y fuentes
└── backend/           # API Node.js + Express
    └── src/
        ├── routes/        # Endpoints de la API
        ├── controllers/   # Lógica de cada ruta
        ├── models/        # Modelos de base de datos
        ├── middlewares/   # Auth, validaciones
        ├── services/      # Lógica de negocio
        ├── config/        # Configuración DB y env
        └── utils/         # Helpers
```

## 🚀 Tecnologías

| Capa | Tecnología |
|------|-----------|
| Mobile | Flutter 3.x (Dart) |
| Backend | Node.js + Express |
| Base de datos | PostgreSQL (Supabase) |
| Autenticación | JWT |
| Estado (Flutter) | Provider / Riverpod |

## 📱 Módulos de la Vista del Cliente

- [x] Estructura base del proyecto
- [ ] Login y Registro
- [ ] Home y navegación
- [ ] Menú y detalle de platos
- [ ] Carrito de compras
- [ ] Confirmación de pedido
- [ ] Seguimiento en tiempo real (6 estados)
- [ ] Historial de pedidos
- [ ] Calificaciones
- [ ] Perfil del cliente
- [ ] Chatbot

## ⚙️ Instalación

### Frontend (Flutter)
```bash
cd frontend
flutter pub get
flutter run
```

### Backend (Node.js)
```bash
cd backend
npm install
cp .env.example .env
npm run dev
```

## 🗓️ Cronograma
Meta: Implementar funcionalidades principales de vista del cliente antes del **3 de julio de 2025**.

---
Desarrollado por **VerVergara** — ver20
