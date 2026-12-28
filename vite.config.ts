import tailwindcss from '@tailwindcss/vite';
import react from '@vitejs/plugin-react';
import path from 'path';
import {defineConfig, loadEnv} from 'vite';
import {partage} from './scripts/partage';
import {BRAND} from './src/brand';

export default defineConfig(({mode}) => {
  return {
    plugins: [
      react(),
      tailwindcss(),
      {
        name: 'brand-html',
        transformIndexHtml: (html: string) =>
          html
            .replaceAll('__BRAND_NAME__', BRAND.name)
            .replaceAll('__BRAND_URL__', BRAND.url)
            .replaceAll('__BRAND_TAGLINE__', BRAND.tagline)
            .replaceAll('__BRAND_DESCRIPTION__', BRAND.description),
      },
      partage(loadEnv(mode, process.cwd(), 'VITE_')),
    ],
    resolve: {
      alias: {
        '@': path.resolve(__dirname, '.'),
      },
    },
    server: {
      // HMR is disabled in AI Studio via DISABLE_HMR env var.
      // Do not modify: file watching is disabled to prevent flickering during agent edits.
      hmr: process.env.DISABLE_HMR !== 'true',
      // Disable file watching when DISABLE_HMR is true to save CPU during agent edits.
      watch: process.env.DISABLE_HMR === 'true' ? null : {},
    },
  };
});
