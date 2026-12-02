# AGENTS.md — sitio luisbertel.dev

Responde siempre en **español**. Sitio personal de Luis Bertel (Astro, estático, desplegado en Cloudflare).

## Reglas

1. **Nunca inventes datos.** El contenido sale del CV ya revisado (`../cv/`, ver `../cv/AGENTS.md`). Cualquier
   dato nuevo se confirma con Luis antes de publicarlo.
2. **Repositorio público:** nunca copies aquí `cuestionario.md`, el CvLAC, `linkedin.md` ni las notas privadas
   de `../cv`. Solo los PDF públicos generados con `npm run cv`.
3. Los PDF públicos **no llevan teléfono** (`--input publico=true`); el script lo verifica.
4. Solo español por ahora; la versión en inglés llegará con el CV en inglés.
5. Cuando cambie el CV (perfil, cargos, publicaciones), actualiza también `src/pages/index.astro`.

## Desarrollo

When starting the dev server, use background mode:

```
astro dev --background
```

Manage the background server with `astro dev stop`, `astro dev status`, and `astro dev logs`.

Documentación de Astro: https://docs.astro.build
