# 🧘‍♀️ Descanso Menta

**Mindfulness app con diseño Liquid Glass para iOS**

Una aplicación moderna de mindfulness que utiliza Apple Intelligence para proporcionar experiencias personalizadas de meditación y respiración consciente.

## ✨ Características

### 🎨 Diseño Liquid Glass
- Interfaz moderna con efectos glassmorphism
- Animaciones fluidas y transiciones suaves
- Diseño inspirado en iOS moderno
- Efectos visuales de blur y transparencia

### 🧠 Apple Intelligence
- Recomendaciones personalizadas basadas en IA
- Análisis de patrones de uso
- Sugerencias contextuales según hora del día
- Optimización de duración de sesiones

### 🧘 Módulos de Mindfulness

#### Meditación Guiada
- Sesiones de 5 a 30 minutos
- Múltiples tipos: Atención Plena, Amor y Compasión, Relajación Profunda
- Animación de mandala durante la sesión
- Temporizador visual

#### Ejercicios de Respiración
- Técnica 4-4-6 recomendada por IA
- Respiración cuadrada
- Ejercicios nocturnos para mejor sueño
- Animaciones de círculos sincronizadas con la respiración

#### Seguimiento de Progreso
- Racha de días consecutivos
- Estadísticas detalladas
- Gráficos de actividad semanal
- Sistema de logros

### 🎯 Características Adicionales
- Onboarding personalizado y atractivo
- Pantalla de bienvenida con animaciones
- Frases inspiradoras
- Sistema de tabs intuitivo
- Modo oscuro por defecto con gradientes dinámicos

## 🛠 Tecnologías

- **Swift 5.9+**
- **SwiftUI** - Framework de UI declarativa
- **Combine** - Programación reactiva
- **Core ML** (preparado para modelos de IA)
- **UserDefaults** - Persistencia local
- **Foundation Framework** - Funcionalidades base de iOS

## 📱 Requisitos

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## 🏗 Estructura del Proyecto

```
DescansoMenta/
├── DescansoMentaApp.swift          # Entry point de la app
├── ContentView.swift                # Vista principal con TabView
│
├── Design/
│   ├── LiquidGlassStyle.swift      # Sistema de diseño liquid glass
│   ├── Colors.swift                 # Paleta de colores
│   └── Animations.swift             # Animaciones personalizadas
│
├── Views/
│   ├── Onboarding/
│   │   └── OnboardingView.swift    # Pantalla de bienvenida
│   ├── Home/
│   │   └── HomeView.swift          # Vista principal con recomendaciones
│   ├── Meditation/
│   │   └── MeditationView.swift    # Módulo de meditación
│   ├── Breathing/
│   │   └── BreathingView.swift     # Módulo de respiración
│   └── Stats/
│       └── StatsView.swift         # Estadísticas y progreso
│
├── Models/
│   └── MindfulnessModels.swift     # Modelos de datos
│
├── Services/
│   └── AIRecommendationService.swift # Servicio de IA
│
└── Assets.xcassets/
    └── AppIcon.appiconset/          # Iconos de la app
```

## 🎨 Diseño Liquid Glass

El diseño "Liquid Glass" implementado incluye:

- **Glassmorphism**: Efectos de vidrio con blur y transparencia
- **Gradientes dinámicos**: Animaciones de color suaves
- **Bordes luminosos**: Contornos sutiles con gradientes
- **Sombras suaves**: Profundidad y elevación
- **Partículas flotantes**: Elementos animados de fondo
- **Transiciones spring**: Animaciones con física realista

### Modificadores Personalizados

```swift
.liquidGlass(cornerRadius: 30, opacity: 0.2)
.liquidGlassCard(padding: 20)
.shimmer()
.pulse()
.springAppear(delay: 0.2)
```

## 🤖 Funcionalidades de IA

### Recomendaciones Contextuales
La app analiza:
- Hora del día
- Patrones de uso históricos
- Estado emocional (mood tracking)
- Duración preferida de sesiones

### Algoritmos Implementados
- Análisis de patrones de tiempo
- Detección de preferencias de tipo de sesión
- Cálculo de mejora de estado anímico
- Optimización de duración según disponibilidad

## 📊 Características de Performance

- **Lazy Loading**: Optimización de memoria
- **Animations**: Hardware-accelerated
- **State Management**: Uso eficiente de @State, @StateObject
- **Lightweight**: Sin dependencias externas pesadas

## 🎯 Uso

1. **Primera vez**: Completa el onboarding ingresando tu nombre
2. **Inicio**: Recibe recomendaciones personalizadas de IA
3. **Meditación**: Selecciona duración y tipo, luego comienza la sesión
4. **Respiración**: Sigue las animaciones visuales para ejercicios guiados
5. **Progreso**: Revisa tus estadísticas y logros desbloqueados

## 🏆 Sistema de Logros

- **Primer Paso**: Completa tu primera sesión
- **Constante**: Mantén una racha de 7 días
- **Maestro del Mindfulness**: Completa 50 sesiones
- **Maratonista Mental**: Acumula 1000 minutos

## 🎨 Paleta de Colores

```swift
// Colores principales
mindfulPurple: #667eea
mindfulPink: #764ba2
mindfulBlue: #4facfe
mindfulLightPink: #f093fb

// Meditación
meditationCalm: #a8edea
meditationDeep: #fed6e3

// Respiración
breatheIn: #89f7fe
breatheOut: #66a6ff

// Acentos
accentGold: #f6d365
accentCoral: #fda085
successGreen: #30cfd0
```

## 🔮 Futuras Mejoras

- [ ] Integración con HealthKit
- [ ] Sonidos y música de fondo
- [ ] Más tipos de meditación
- [ ] Widget para iOS
- [ ] Apple Watch companion app
- [ ] iCloud sync
- [ ] Recordatorios inteligentes
- [ ] Exportar estadísticas
- [ ] Temas personalizables
- [ ] Modo offline completo

## 👨‍💻 Desarrollo

### Compilar el proyecto

```bash
# Clonar el repositorio
git clone https://github.com/mitre88/descanso-menta.git
cd descanso-menta

# Abrir en Xcode
open DescansoMenta.xcodeproj
```

### Arquitectura

- **MVVM Pattern**: Separación clara de vistas y lógica
- **SwiftUI**: Declarative UI
- **Combine**: Reactive data flow
- **Repository Pattern**: Gestión de datos

## 📄 Licencia

Este proyecto está bajo la licencia MIT.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📧 Contacto

Para preguntas o sugerencias, por favor abre un issue en GitHub.

---

**Hecho con ❤️ y SwiftUI**

*Encuentra tu paz interior con Descanso Menta* 🧘‍♀️✨
