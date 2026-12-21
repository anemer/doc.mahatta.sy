#!/usr/bin/env bash
set -euo pipefail

if [ ! -d .git ]; then
  echo "Erreur : lance ce script à la racine du dépôt local doc.mahatta.sy." >&2
  exit 1
fi

DOCS_BASE="${DOCS_BASE:-/doc.mahatta.sy/}"

mkdir -p \
  .github \
  .github/workflows \
  docs/.vitepress/theme \
  docs/ar/guides \
  docs/fr/guides \
  docs/en/guides \
  docs/public/images

cat <<'EOF' > .gitignore
node_modules/
docs/.vitepress/dist/
docs/.vitepress/cache/
.DS_Store
EOF

cat <<'EOF' > package.json
{
  "name": "doc.mahatta.sy",
  "private": true,
  "scripts": {
    "docs:dev": "vitepress dev docs",
    "docs:build": "vitepress build docs",
    "docs:preview": "vitepress preview docs"
  },
  "devDependencies": {
    "vitepress": "^1.6.3"
  }
}
EOF

cat <<'EOF' > LICENSE
Copyright (c) 2026 Mahatta (احسن محطة) — https://mahatta.sy
All rights reserved.

Public visibility of this repository and publication via GitHub Pages do not
grant any license to copy, mirror, modify, sublicense, or redistribute this
documentation without prior written permission from the owner.

Contributions (issues, pull requests, translations) are welcome under review
and are accepted only on the understanding that merged contributions become
part of Mahatta's documentation under the owner's rights.
EOF

cat <<'EOF' > .github/CODEOWNERS
* @anemer
EOF

cat <<'EOF' > CONTRIBUTING.md
# Contribuer à doc.mahatta.sy

- Les contributions (corrections, traductions AR/FR/EN, améliorations de guides) sont soumises à relecture avant fusion.
- Aucune cession implicite de droits de republication aux tiers : le contenu reste sous droits réservés de **Mahatta (احسن محطة)**.
- Ne pas copier ici les pages légales (`Privacy Policy & Data Deletion`, `Terms of Service`), qui restent sur `https://www.mahatta.sy`.
- Ne pas publier de secrets, seuils anti-spam ou captures contenant des visages, plaques d'immatriculation ou métadonnées EXIF.
EOF

cat <<EOF > docs/.vitepress/config.mts
import { defineConfig } from 'vitepress'

const base = process.env.DOCS_BASE || '${DOCS_BASE}'

export default defineConfig({
  title: 'Mahatta (احسن محطة)',
  description: 'Documentation publique, FAQ et guides pas à pas pour mahatta.sy',
  base,
  lastUpdated: true,
  cleanUrls: true,

  themeConfig: {
    search: {
      provider: 'local'
    },
    socialLinks: [
      { icon: 'github', link: 'https://github.com/anemer/doc.mahatta.sy' }
    ]
  },

  locales: {
    ar: {
      label: 'العربية',
      lang: 'ar',
      dir: 'rtl',
      link: '/ar/',
      themeConfig: {
        nav: [
          { text: 'الأسئلة الشائعة', link: '/ar/faq' },
          { text: 'الأدلة', link: '/ar/guides/report-status' },
          { text: 'mahatta.sy', link: 'https://mahatta.sy' }
        ],
        sidebar: [
          {
            text: 'البدء',
            items: [
              { text: 'نظرة عامة', link: '/ar/' },
              { text: 'الأسئلة الشائعة', link: '/ar/faq' },
              { text: 'العمارة التقنية (مختصر)', link: '/ar/architecture' }
            ]
          },
          {
            text: 'أدلة خطوة بخطوة',
            items: [
              { text: 'الإبلاغ عن حالة المحطة', link: '/ar/guides/report-status' },
              { text: 'مطالبة بملف محطة أو ورشة', link: '/ar/guides/claim-station' },
              { text: 'المشاركة عبر واتساب', link: '/ar/guides/share-whatsapp' }
            ]
          }
        ]
      }
    },
    fr: {
      label: 'Français',
      lang: 'fr-FR',
      dir: 'ltr',
      link: '/fr/',
      themeConfig: {
        nav: [
          { text: 'FAQ', link: '/fr/faq' },
          { text: 'Guides', link: '/fr/guides/report-status' },
          { text: 'mahatta.sy', link: 'https://mahatta.sy' }
        ],
        sidebar: [
          {
            text: 'Démarrage',
            items: [
              { text: 'Présentation', link: '/fr/' },
              { text: 'FAQ', link: '/fr/faq' },
              { text: 'Architecture (haut niveau)', link: '/fr/architecture' }
            ]
          },
          {
            text: 'Guides pas à pas',
            items: [
              { text: 'Signaler la disponibilité', link: '/fr/guides/report-status' },
              { text: 'Revendiquer une fiche POI', link: '/fr/guides/claim-station' },
              { text: 'Partager sur WhatsApp', link: '/fr/guides/share-whatsapp' }
            ]
          }
        ]
      }
    },
    en: {
      label: 'English',
      lang: 'en-US',
      dir: 'ltr',
      link: '/en/',
      themeConfig: {
        nav: [
          { text: 'FAQ', link: '/en/faq' },
          { text: 'Guides', link: '/en/guides/report-status' },
          { text: 'mahatta.sy', link: 'https://mahatta.sy' }
        ],
        sidebar: [
          {
            text: 'Getting Started',
            items: [
              { text: 'Overview', link: '/en/' },
              { text: 'FAQ', link: '/en/faq' },
              { text: 'Architecture Overview', link: '/en/architecture' }
            ]
          },
          {
            text: 'Step-by-Step Guides',
            items: [
              { text: 'Report Station Status', link: '/en/guides/report-status' },
              { text: 'Claim a POI Listing', link: '/en/guides/claim-station' },
              { text: 'Share on WhatsApp', link: '/en/guides/share-whatsapp' }
            ]
          }
        ]
      }
    }
  }
})
EOF

cat <<'EOF' > docs/.vitepress/theme/style.css
html[dir='rtl'] .VPContent,
html[dir='rtl'] .VPDoc {
  text-align: right;
}

html[dir='rtl'] code,
html[dir='rtl'] pre {
  direction: ltr;
  text-align: left;
}
EOF

cat <<EOF > .github/workflows/deploy.yml
name: Deploy docs to GitHub Pages

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages
  cancel-in-progress: true

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: npm

      - name: Install dependencies
        run: npm ci

      - name: Build VitePress
        run: npm run docs:build
        env:
          DOCS_BASE: ${DOCS_BASE}

      - name: Upload artifact
        uses: actions/upload-pages-artifact@v3
        with:
          path: docs/.vitepress/dist

  deploy:
    needs: build
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: \${{ steps.deployment.outputs.page_url }}
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4
EOF

cat <<'EOF' > docs/fr/index.md
# Mahatta (احسن محطة) — Documentation

Portail public d'aide, de FAQ et de guides pas à pas pour [mahatta.sy](https://mahatta.sy).

- **POI couverts :** stations-service, bornes VE, garages, stations de lavage, aires de repos.
- **Approche :** repères locaux (**« نقطة علام »**), partage WhatsApp et sobriété sur connexions 3G/4G.
- **Mentions légales :** la politique de confidentialité, la suppression de données et les CGU restent sur [www.mahatta.sy](https://www.mahatta.sy).
EOF

cat <<'EOF' > docs/fr/faq.md
# FAQ

- **Est-ce gratuit pour les conducteurs ?** Oui, l'accès aux statuts et aux fiches est gratuit.
- **Où lire la confidentialité et les CGU ?** Sur [www.mahatta.sy/en/privacy-policy](https://www.mahatta.sy/en/privacy-policy) et [www.mahatta.sy/en/terms-of-service](https://www.mahatta.sy/en/terms-of-service).
EOF

cat <<'EOF' > docs/fr/architecture.md
# Architecture (vue haut niveau)

- **Frontend :** Next.js (App Router), optimisé pour les réseaux mobiles.
- **Hébergement & métriques :** Vercel (avec Vercel Analytics).
- **Données & auth :** Supabase (PostgreSQL, Auth, Storage).

Les détails internes de sécurité, seuils anti-spam et politiques RLS ne sont pas publiés ici.
EOF

for slug in report-status claim-station share-whatsapp; do
  cat <<EOF > "docs/fr/guides/${slug}.md"
# Guide : ${slug}

Brouillon à compléter pour **mahatta.sy**. Rappel photo : pas de visages, pas de plaques d'immatriculation, métadonnées EXIF retirées.
EOF
done

cat <<'EOF' > docs/ar/index.md
# أحسن محطة (Mahatta) — التوثيق

الوثائق العامة والأسئلة الشائعة والأدلة خطوة بخطوة لمنصة [mahatta.sy](https://mahatta.sy).
EOF

cat <<'EOF' > docs/ar/faq.md
# الأسئلة الشائعة

- **هل المنصة مجانية للسائقين؟** نعم.
- **السياسات والشروط:** متوفرة على [www.mahatta.sy](https://www.mahatta.sy).
EOF

cat <<'EOF' > docs/ar/architecture.md
# البنية التقنية (نظرة عامة)

واجهة Next.js، استضافة Vercel، وقاعدة بيانات وخدمات Supabase مع مراعاة شبكات الجيل الثالث والرابع.
EOF

for slug in report-status claim-station share-whatsapp; do
  cat <<EOF > "docs/ar/guides/${slug}.md"
# دليل: ${slug}

مسودة قيد التحديث لمنصة **mahatta.sy** (مع الالتزام بعدم تصوير الوجوه أو اللوحات).
EOF
done

cat <<'EOF' > docs/en/index.md
# Mahatta (احسن محطة) — Documentation

Public help center, FAQ, and step-by-step guides for [mahatta.sy](https://mahatta.sy).
EOF

cat <<'EOF' > docs/en/faq.md
# FAQ

- **Is it free for drivers?** Yes.
- **Legal pages:** Privacy Policy, Data Deletion, and Terms of Service remain on [www.mahatta.sy](https://www.mahatta.sy).
EOF

cat <<'EOF' > docs/en/architecture.md
# Architecture Overview

High-level stack: Next.js (App Router), Vercel, and Supabase, designed for low-bandwidth mobile connections.
EOF

for slug in report-status claim-station share-whatsapp; do
  cat <<EOF > "docs/en/guides/${slug}.md"
# Guide: ${slug}

Draft guide for **mahatta.sy**. Keep photos free of faces, license plates, and EXIF metadata.
EOF
done

if command -v npm >/dev/null 2>&1; then
  npm install
else
  echo "npm introuvable : lance 'npm install' manuellement."
fi

echo "Initialisation terminée. Lance : npm run docs:dev"