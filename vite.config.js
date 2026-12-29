import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import { VitePWA } from 'vite-plugin-pwa'
import { defineConfig } from 'vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
    VitePWA({
      registerType: 'autoUpdate',
      includeAssets: ['favicon.svg', 'logo-toan-thay-trinh.png'],
      manifest: {
        name: 'TOÁN THẦY TRỊNH – OLYMPIAD MATH',
        short_name: 'Toán Thầy Trịnh',
        description: 'Nền tảng bồi dưỡng học sinh giỏi Toán Cấp 2 (Lớp 6–9)',
        theme_color: '#15803D',
        background_color: '#FFFFFF',
        display: 'standalone',
        start_url: '/',
        icons: [
          {
            src: '/logo-toan-thay-trinh.png',
            sizes: '512x512',
            type: 'image/png',
            purpose: 'any maskable',
          },
        ],
      },
    }),
  ],
})
