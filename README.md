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

## v0.6 — Camille
La interfaz integra cinco estados del avatar en Conversar y Profesor IA, con animación visual durante reproducción y reconocimiento. Para incorporar los retratos WebP, subir la carpeta `camille/` al directorio raíz del repositorio: `idle.webp`, `speaking.webp`, `listening.webp`, `thinking.webp`, `success.webp`. Hasta entonces se muestra una bandera francesa de respaldo. No hay sincronización labial precisa; las imágenes cambian según eventos del navegador. El profesor IA requiere aún activar su backend.

### v0.6.1
Movimiento continuo de retrato, parpadeo y movimiento de labios aproximados mediante Canvas (no sincronización por fonemas); aviso si faltan archivos de imagen. Requiere subir los cinco WebP en `camille/`. Respeta preferencia de movimiento reducido. Verificado código y generación de HTML; pendiente prueba visual en navegador con las imágenes.

### v0.6.2
Los cinco retratos WebP están en la raíz del repositorio. Se corrigieron las rutas y la caché; no es necesario moverlos ni volver a subirlos.

### v0.6.3
Se elimina el lienzo que tapaba las expresiones; cada estado utiliza su propio retrato y una animación CSS diferenciada. El botón Probar 5 animaciones permite recorrer todos los estados sin micrófono ni IA. Las expresiones son retratos animados, no una animación facial articulada ni lip-sync. Se conserva la preferencia de movimiento reducido del sistema.

### v0.7
Camille ocupa la columna lateral en las pantallas de estudio y conversación. Cinco poses transparentes de cuerpo completo y un bucle WebP de seis fotogramas de habla, con encuadre más cercano al hablar. Subir los seis archivos `camille-v7-*.webp` directamente a la raíz del repositorio. Si faltan, se muestran los retratos anteriores. La animación sigue los eventos de voz, pero no sincroniza fonemas; los demás estados usan movimiento CSS. Los archivos nuevos se guardan en caché al cargarlos.

### v0.8 — Ruta de aprendizaje
Portada más compacta, cinco etapas temáticas que agrupan las 48 lecciones sin modificar identificadores, meta local de diez actividades por día, reanudación de lecciones pendientes, ejercicios centrados en contenido explorado y repaso de errores. Camille reacciona a respuestas y ejercicios orales; se precargan los seis recursos nuevos. Los resultados reconocidos por texto no equivalen a evaluación fonética; el progreso mide exploración, no certificación A1. El Profesor IA permanece pendiente de activación. Pruebas de sintaxis, contenido, HTML y conteo diario realizadas; falta prueba interactiva del navegador.

### v0.9 — Academia oscura
Rediseño visual inspirado en la referencia seleccionada: navegación lateral con iconos, fondo azul noche, tarjetas de progreso y aula virtual con Camille protagonista sobre el diálogo. Zona de micrófono centrada y adaptación móvil. Se conservan todos los módulos, 500 entradas y 48 lecciones. Se usan los retratos y WebP animado existentes; sin nuevas imágenes ni activación de API. Pruebas de generación HTML para 11 pantallas y sintaxis realizadas; pendiente verificación visual e interactiva en navegador.

### v1.0 — Motivación y progreso
XP por nuevas frases (5), aciertos (10) y respuestas de diálogo aceptadas (15), con límites diarios para los puntos de práctica repetible. Desafío diario de 3 frases nuevas exploradas, 5 aciertos y 1 respuesta de diálogo (+30 XP una vez por día). Racha de actividad local, nivel de experiencia cada 200 XP, 12 logros y actividad de siete días. Los XP comienzan en cero desde v1.0; se conservan los registros anteriores y los logros que pueden deducirse de ellos. No equivalen a una certificación lingüística. Pruebas simuladas de las 11 pantallas, migración local y bonus diario; pendiente prueba interactiva del navegador. Profesor IA aún sin activar.

### v1.1 — Atelier interactif
Cuatro juegos: asociación de palabras con pictogramas, identificación auditiva, memoria de cuatro parejas e historias de decisión guiada (cafetería, estación y visita a Chile). 48 objetos en seis temas, tres historias de tres pasos, preguntas y opciones aleatorias para vocabulario, retroalimentación, voz francesa, XP y repaso de errores de vocabulario. Sin cronómetro ni penalizaciones de vidas. Los pictogramas se muestran con emoji del sistema, no fotografías. Los juegos se ejecutan localmente; voz depende de las capacidades del navegador. Se conserva la clave de progreso y las 500 entradas. Pruebas simuladas de partidas completas, respuestas incorrectas, duplicación de respuestas y reintento de memoria; pendiente validación visual y de audio real en navegador. Profesor IA todavía no activado.

### v1.2 — Motion update
Animaciones CSS de giro de cartas, aciertos, errores, entrada de pantallas, burbujas y trofeos. Avisos animados de XP y confeti al completar desafíos diarios o juegos; indicador del micrófono y fundido de retratos de Camille. Camille conserva los seis fotogramas del WebP anterior; no se añadieron poses ni sincronización labial. Se respeta la preferencia de movimiento reducido. Pruebas simuladas de giro, parejas, prevención de doble puntuación y juegos completos; pendiente prueba visual real. El repaso espaciado sigue pendiente.

### v1.3 — Camille · Laboratorio de modulación
Se reutilizan seis fotogramas de habla transparentes mediante ImageDecoder y Canvas cuando están disponibles. Selección de poses abierta/cerrada, gestos y parpadeo según texto y tiempo estimado; reajuste al recibir eventos de palabra de SpeechSynthesis. Palabra actual resaltada, laboratorio con frase libre (hasta 300 caracteres), ejemplos, velocidad normal/lenta y detener. Si el navegador no permite decodificar, se conserva el WebP animado; si solicita movimiento reducido, se usa el retrato fijo. No hay visemas fonéticos reales ni sincronización labial exacta. Sin API nueva, sin archivos adicionales. Pruebas simuladas de tokenización, límites de palabra, tiempos y 13 pantallas; falta prueba de decodificación, voz y movimiento real en navegador. Se mantienen las 500 entradas y la clave de progreso. Profesor IA pendiente de activación.

### v1.4 — Articulación independiente
Siete estados visuales aproximados de boca derivados de los fotogramas existentes mediante remuestreo y máscara suave. Gestos corporales más espaciados, parpadeo, respiración simulada, transiciones de boca, grupos ortográficos franceses, pausas según puntuación y ajuste de tempo a los eventos de palabra. Indicador de articulación en laboratorio. No son visemas exactos ni análisis fonético: F/V usa apertura estrecha aproximada, y las reglas de letras no resuelven todas las excepciones francesas. Se conserva el respaldo WebP, el movimiento reducido, las 500 entradas y el progreso. Se inspeccionó el recurso original, se comprobó visualmente un prototipo de los recortes y se ejecutaron pruebas simuladas de 13 pantallas, pausas, grupos de letras, tempo y deformación. Falta validar el resultado final interactivo en navegador real.

### v1.4.2 — Natural speech restored
Camille vuelve al WebP original sin deformación facial; seguimiento textual aproximado conservado, panel lateral en conversación y laboratorio.

### v1.5 — Repaso inteligente
Agenda local de repaso espaciado con intervalos de 1, 3, 7, 14, 30 y 60 días. Las frases conocidas y errores anteriores se incorporan a la cola inicial; nuevas frases exploradas se programan al día siguiente. Aciertos en fecha de repaso avanzan una etapa; errores reinician el intervalo y quedan pendientes hoy. Aciertos repetidos antes de la fecha no aceleran la etapa. Sesiones de hasta 10 frases y agenda de siete días; ejercicios y juegos alimentan la memoria. Se conserva la animación natural de Camille v1.4.2, 500 entradas y el progreso local. No implica certificación de dominio ni IA externa. Pruebas simuladas de migración, duplicación, errores y navegación; falta prueba interactiva en navegador.


### v1.6 — Respaldo portátil
Desde Mi progreso se puede descargar un JSON y restaurarlo en otro dispositivo. Incluye frases, lecciones, ejercicios, errores, actividad, XP, rachas, desafíos y agenda de repaso. El formato tiene versión, validación de identificadores, fechas y contadores; la restauración requiere confirmación y reemplaza, no combina, el progreso. No incluye credenciales ni historial del tutor. Se mantiene la clave local anterior. Pruebas de validación: conservación de XP y repaso, rechazo de seis archivos incompatibles. Pendiente prueba interactiva de descarga/restauración en navegador. No activa servicios externos.


### v1.6.1 — Conversación guiada y comprensión auditiva
Tres nuevos escenarios (hotel, supermercado e indicaciones), total ocho escenarios guiados. Modo escucha con texto y traducción ocultos hasta solicitar ayuda; el reconocimiento de micrófono rellena el campo y espera confirmación del alumno. Las respuestas previstas se cotejan por igualdad normalizada, evitando falsos positivos por similitud; una frase no prevista puede ser lingüísticamente válida. Se conserva el nombre libre en presentación con fórmulas básicas. Seis pruebas del comparador y sintaxis JS superadas; falta prueba interactiva de voz y navegador. No es IA generativa ni añade servicios de pago. Conserva el progreso de v1.6.


### v1.7 — Preparación del tutor privado
Backend actualizado para claves modernas y legacy de Supabase, validación de mensajes alternados, respuestas a JSON inválido y protección de cuota existente. Interfaz de tutor con controles de voz automática, detener voz y traducción. Sin proyecto dedicado, la IA sigue deshabilitada y la práctica guiada continúa disponible. Sin credenciales en GitHub. Pruebas simuladas del validador y sintaxis del frontend; despliegue y pruebas reales pendientes.


### v1.7.1 — Gemini gratuito
Proveedor cambiado a Gemini 3.1 Flash-Lite. Se mantiene límite local de 30 consultas por día y acceso privado; configuración pública del proyecto dedicado incorporada. La cuenta autorizada, secretos y prueba real aún pendientes. Sin fallback a modelos de pago. Google puede utilizar texto del nivel gratuito para mejorar sus productos. Mantener el proyecto Gemini sin facturación.


### v1.7.2 — Modulación de Camille
Reproduce los seis fotogramas WebP originales con ImageDecoder, alternando poses de boca cerrada/abierta según unidades ortográficas aproximadas, pausas y eventos de palabra de SpeechSynthesis. Gestos originales ocasionales; no aplica deformación facial. Si no hay ImageDecoder, se conserva la animación WebP de respaldo. Respeta movimiento reducido. La respuesta de Gemini se renderiza antes de iniciar la voz; detención, nueva conversación y salida limpian la animación. Pruebas de sintaxis y selección de fotogramas simuladas; pendiente verificación real de decodificación, audio y sincronía en navegador. No modifica Gemini, datos ni progreso.


### v1.7.3 — Animación más fluida
Envolvente de apertura aproximada por unidades de texto, ataque y cierre progresivos, mezcla alfa de dos poses originales cercanas sin deformación, gestos espaciados por tiempo y reproducción de boca a frecuencia de refresco de pantalla (texto actualizado a menor frecuencia). Se conserva el fallback WebP y movimiento reducido. Pruebas matemáticas y sintaxis superadas; pendiente comprobación visual, especialmente posibles dobles contornos durante mezcla. No hay sincronía por audio ni visemas reales. Sin cambios en Gemini ni progreso.
