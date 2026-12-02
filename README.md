# luisbertel.dev

Sitio personal de Luis Bertel: desarrollador backend senior y docente universitario.

Hecho con [Astro](https://astro.build) y publicado en Cloudflare.

## Comandos

| Comando | Qué hace |
|---|---|
| `npm install` | Instala las dependencias |
| `npm run dev` | Servidor local en `http://localhost:4321` |
| `npm run build` | Genera el sitio estático en `dist/` |
| `npm run cv` | Recompila los CV públicos (sin teléfono) desde `../cv` hacia `public/cv/` |

## Actualizar los CV

Los PDF de `public/cv/` se generan desde el proyecto Typst del CV, que vive en una carpeta privada
(`../cv`). Después de cambiar el CV:

```sh
npm run cv
git add public/cv && git commit -m "Actualiza los CV" && git push
```
