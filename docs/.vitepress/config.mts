import { defineConfig } from 'vitepress'

export default defineConfig({
  title: 'Mahatta.sy',
  description: 'Public documentation, FAQ and step-by-step guides for mahatta.sy',
  base: '/',
  lastUpdated: true,
  cleanUrls: true,
  head: [
    ['link', { rel: 'icon', type: 'image/svg+xml', href: '/icons/favicon.svg' }],
  ],
  themeConfig: {
    logo: '/icons/favicon.svg', // ou { light: '/logo-light.svg', dark: '/logo-dark.svg' }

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
      description: 'الوثائق العامة والأسئلة الشائعة والأدلة خطوة بخطوة لمنصة mahatta.sy',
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
              { text: 'مصادر البيانات', link: '/ar/data-sources' },
              { text: 'الإعلانات: الميزات القادمة', link: '/ar/advertisement' },
              { text: 'العمارة التقنية (مختصر)', link: '/ar/architecture' }
            ]
          },
          {
            text: 'أدلة خطوة بخطوة',
            items: [
              { text: 'إنشاء حساب', link: '/ar/guides/create-account' },
              { text: 'الإبلاغ عن حالة المحطة', link: '/ar/guides/report-status' },
              { text: 'الاستدلال بنقطة علام', link: '/ar/guides/landmarks' },
              { text: 'مطالبة بملف محطة أو ورشة', link: '/ar/guides/claim-station' },
              { text: 'المشاركة عبر واتساب', link: '/ar/guides/share-whatsapp' },
              { text: 'أفضل ممارسات الصور', link: '/ar/guides/photos' }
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
              { text: 'Sources of Data', link: '/en/data-sources' },
              { text: 'Advertisement: Future Features', link: '/en/advertisement' },
              { text: 'Architecture Overview', link: '/en/architecture' }
            ]
          },
          {
            text: 'Step-by-Step Guides',
            items: [
              { text: 'Create an Account', link: '/en/guides/create-account' },
              { text: 'Report Station Status', link: '/en/guides/report-status' },
              { text: 'Use Landmarks', link: '/en/guides/landmarks' },
              { text: 'Claim a POI Listing', link: '/en/guides/claim-station' },
              { text: 'Share on WhatsApp', link: '/en/guides/share-whatsapp' },
              { text: 'Photo Best Practices', link: '/en/guides/photos' }
            ]
          }
        ]
      }
    }
  }
})
