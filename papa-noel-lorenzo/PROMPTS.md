# Papá Noel para Lorenzo Francisco: prompts por toma

Formato: 9:16 vertical, 1080×1920, 4 tomas de ~7-8 s (total ~30 s).
Guarda los clips como `clips/take1.mp4` … `clips/take4.mp4` y ejecuta `./montar.sh`.

## Bloque de personaje (pégalo IDÉNTICO al inicio de cada toma)

> Photorealistic cinematic footage of a traditional Santa Claus, elderly man in his late 60s, full thick white beard and mustache, round wire-rimmed glasses, rosy cheeks, kind twinkling eyes, deep red velvet suit with white fur trim, black belt with gold buckle, red hat with white pom-pom. Warm, loving, joyful expression. He looks directly into the camera as if speaking personally to a child.

## Bloque de escenario (también idéntico en todas)

> Santa's workshop at the North Pole: a crackling fireplace on the left, a decorated Christmas tree with warm lights on the right, wrapped gifts, wooden shelves with toys, warm golden practical lighting. Behind him a window with snow falling gently outside. Shallow depth of field, 35mm cinematic look, soft film grain, vertical 9:16, medium close-up, locked-off camera with very slight handheld drift.

## Bloque de voz (para modelos con audio nativo)

> Voice: mature male, warm, fatherly, deep and gentle; native Castilian Spanish accent from Madrid, Spain (use "z/c" as /θ/, no Latin American seseo). Natural pacing and intonation, not robotic. Precise lip-sync. Very soft instrumental Christmas music in the background, quiet, never covering the voice.

---

## Toma 1 (0-7 s): saludo
Acción: sonríe, levanta ligeramente las cejas, ríe con la barriga al «jo, jo, jo», inclina la cabeza al decir el nombre.
Diálogo (español de España):
«¡Jo, jo, jo! ¡Hola, Lorenzo Francisco! Soy Papá Noel y te mando un saludo muy especial desde el Polo Norte.»

## Toma 2 (7-15 s): cariño
Acción: se lleva una mano al pecho, asiente con orgullo, gesto de aprobación con el pulgar al final.
Diálogo:
«Estoy muy feliz de ver el maravilloso niño y el gran hijo que eres. Sigue portándote así de bien y llenando de alegría a tu familia.»

## Toma 3 (15-22 s): familia
Acción: expresión emocionada y tierna, ojos brillantes, gesto de abrazo con ambas manos.
Diálogo:
«Tus padres y toda la familia te quiere con todo su corazón y está muy orgulloso de ti.»

## Toma 4 (22-30 s): despedida
Acción: abre los brazos como un abrazo, ríe, y termina sonriendo y saludando con la mano a cámara, manteniendo la sonrisa los últimos 2 s.
Diálogo:
«¡Un abrazo enorme, Lorenzo Francisco, y feliz Navidad! ¡Jo, jo, jo!»

---

## Consejos para mantener la coherencia
- Usa la **misma imagen de referencia** (primer fotograma de la toma 1) como "image-to-video" en las tomas 2-4, y la misma semilla si el servicio la ofrece.
- Con avatar parlante (HeyGen, etc.): genera la voz antes en ElevenLabs (voz masculina «Castilian Spanish», Madrid) y súbela como audio; revisa la sincronía.
- Pide cada toma un poco más larga (9 s) y recorta: los modelos suelen estropear el último segundo.
- Genera 2-3 variantes por toma y quédate con la mejor.
- Si el modelo mete subtítulos o texto, añade: `no subtitles, no text, no watermark, no logos`.
- Nota: el guion se ha respetado literalmente («te quiere», «está muy orgulloso»). Gramaticalmente sería «te quieren» / «están muy orgullosos»; cámbialo si prefieres.
