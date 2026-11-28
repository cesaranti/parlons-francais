# Parlons Français v0.5
Aplicación web/PWA de francés inicial para hispanohablantes: 48 lecciones, 500 palabras y frases, 8 conversaciones, 12 fichas de gramática, 5 escenarios de conversación guiada, 26 letras, 20 verbos en presente, dictado y construcción de frases, ejercicios de comprensión, escritura, conversación y progreso local.

## Publicación
En Settings > Pages, selecciona Deploy from a branch, main, /(root) y Save. GitHub Pages debe estar disponible en el plan del repositorio; para GitHub Free personal se necesita un repositorio público. El icono vectorial SVG sustituye los PNG del paquete descargable.

## Uso y limitaciones
No requiere compilación, claves API ni dependencias externas. La síntesis utiliza voces francesas disponibles en el dispositivo. El reconocimiento depende del navegador y puede usar un servicio remoto; no hay servidor propio de audio. La coincidencia textual no califica la fonética. La guía escrita es aproximada. Lecciones y ejercicios pueden funcionar sin conexión una vez almacenados por el service worker; voz y micrófono pueden requerir conexión. Progreso local sin sincronización. Curso introductorio, no certifica A1. Sin tutor IA ni Supabase en esta versión.

## Conversación guiada
La pestaña Conversar utiliza reconocimiento de voz francés o texto escrito y compara respuestas previstas. El interlocutor reproduce preguntas y avanza al reconocer una respuesta. No es un chatbot generativo ni una evaluación fonética. El reconocimiento puede requerir conexión y permiso de micrófono; el progreso existente conserva su clave local.

## Profesor IA (v0.5)
Interfaz y backend preparados, servicio aún deshabilitado. Ver [instrucciones de activación privada](backend/README.md). No hay claves privadas en el código nuevo. Las 500 entradas y conversación guiada siguen disponibles sin API.
