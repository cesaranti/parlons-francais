# Profesor IA — Gemini (v1.7.1)
Proyecto dedicado: Parlons-Francais. El cliente usa únicamente su URL y clave publicable. El tutor usa gemini-3.1-flash-lite mediante generateContent, sin proveedor alternativo ni herramientas de búsqueda. Mantener el proyecto de Google AI Studio en Free Tier, sin facturación vinculada. No se puede verificar el nivel de facturación mediante una API key de generación.

1. En Supabase Authentication, deshabilitar el registro público y crear manualmente una cuenta autorizada; copiar su UUID.
2. En Google AI Studio (https://aistudio.google.com/api-keys), crear una clave de un proyecto dedicado con Free Tier. No activar Set up billing. Comprobar cuota en https://aistudio.google.com/rate-limit.
3. En Edge Function Secrets, guardar GEMINI_API_KEY y TUTOR_ALLOWED_USER_IDS (UUIDs separados por comas). No incluir secretos en GitHub, chat ni HTML. El entorno de Supabase aporta las claves del servidor y el código valida el JWT mediante /auth/v1/user. El gateway JWT está desactivado porque la función autentica por sí misma.
4. El SQL de cuota ya fue ejecutado en el proyecto dedicado: 30 turnos por usuario/día UTC, con reserva previa y rechazo de clientes directos. Verificar 401, 403, 400, 429 y respuesta 200 con los cinco campos tras configurar secretos.
5. Probar login, voz, corrección, cambio de tema, cierre de sesión y fallback guiado. No enviar datos sensibles: Google puede usar contenido gratuito para mejorar sus productos. Se envía texto y hasta diez mensajes anteriores, no audio crudo. Las cuotas de Google pueden ser inferiores al límite local y variar por cuenta. No habilitar pago sin autorización.

Documentación: https://ai.google.dev/gemini-api/docs/pricing y https://ai.google.dev/gemini-api/docs/billing.
