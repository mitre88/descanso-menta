# 📱 Generación de Iconos para Descanso Menta

## Diseño del Icono

El icono de la app debe representar:
- **Mindfulness**: Paz, calma, meditación
- **Liquid Glass**: Estética moderna y transparente
- **Colores**: Gradiente purple-pink (#667eea → #764ba2)

## Especificaciones del Icono

### Dimensiones requeridas:
- **1024x1024px** - App Store y iOS (principal)
- Formato: PNG sin transparencia
- Color space: sRGB o P3
- Sin alpha channel

### Concepto Visual

```
┌─────────────────────────┐
│                         │
│    Gradiente suave      │
│    Purple → Pink        │
│                         │
│    ╭─────────╮          │
│   │  Círculo  │         │ (Representando meditación)
│   │ Interior  │         │
│    ╰─────────╯          │
│                         │
│   Líneas de onda        │ (Representando respiración)
│   sutiles               │
│                         │
└─────────────────────────┘
```

## Generación del Icono

### Opción 1: Figma/Sketch
1. Crear canvas de 1024x1024px
2. Aplicar gradiente de fondo (#667eea → #764ba2)
3. Añadir círculo central con glassmorphism
4. Agregar elementos de onda/respiración
5. Exportar como PNG @1x

### Opción 2: SF Symbols + Gradiente
Usar símbolos nativos de iOS:
- `brain.head.profile` o `figure.mind.and.body`
- Aplicar gradiente purple-pink
- Añadir efecto glass

### Opción 3: IA Generativa
Prompt sugerido:
```
"Minimalist app icon for mindfulness meditation app,
liquid glass design, gradient from purple #667eea to pink #764ba2,
centered meditation symbol or breathing circle,
modern iOS style, clean and simple, 1024x1024"
```

Herramientas recomendadas:
- Midjourney
- DALL-E 3
- Stable Diffusion

## Colocación del Icono

Una vez generado el icono `icon-1024.png`:

```bash
# Copiar el icono a la carpeta de assets
cp icon-1024.png DescansoMenta/Assets.xcassets/AppIcon.appiconset/
```

## Variantes Adicionales (Opcional)

Para mejor soporte en diferentes contextos:
- **180x180** - iPhone notification
- **120x120** - iPhone app
- **87x87** - iPhone settings
- **80x80** - iPad notification
- **58x58** - Spotlight

Xcode puede generar automáticamente estas variantes desde el 1024x1024.

## Paleta de Colores del Icono

```
Primary:   #667eea (Purple)
Secondary: #764ba2 (Pink)
Accent:    #f093fb (Light Pink) - opcional
```

## Mockup del Icono

Para visualizar cómo se vería:

1. **Fondo púrpura-rosa degradado**
2. **Círculo central blanco translúcido** (glass effect)
3. **Símbolo de meditación** o **líneas de respiración**
4. **Sombra suave** para dar profundidad

## Validación

Antes de usar el icono, verificar:
- [ ] Sin transparencia (fondo opaco)
- [ ] Dimensiones exactas: 1024x1024px
- [ ] Formato PNG
- [ ] Legible en tamaños pequeños
- [ ] Coincide con el diseño liquid glass de la app

## Nota Importante

El archivo placeholder `icon-1024.png` debe ser creado manualmente usando las herramientas sugeridas arriba. El sistema de archivos de assets ya está configurado para recibirlo.

---

**Tip**: Para una apariencia consistente con el diseño liquid glass de la app, el icono debe tener:
- Bordes redondeados suaves
- Gradientes sutiles
- Efecto de profundidad
- Paleta de colores coherente con la app
