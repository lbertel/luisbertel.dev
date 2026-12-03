import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

// Cuentos de oficina: historias del oficio, publicadas antes en LinkedIn.
const cuentos = defineCollection({
  loader: glob({ pattern: '*.md', base: './src/content/cuentos' }),
  schema: z.object({
    titulo: z.string(),
    subtitulo: z.string().optional(),
    resumen: z.string(),
    fecha: z.coerce.date(),
    original: z.url().optional(),
  }),
});

export const collections = { cuentos };
