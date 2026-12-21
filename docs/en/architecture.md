# Architecture Overview

This is a high-level description of the public product, not a deployment or security specification.

| Area | Public-facing role |
| --- | --- |
| Next.js App Router | The application uses the Next.js App Router, React and TypeScript. Public pages are organized by language, including Arabic and English; the interactive map is a separate client-side experience. |
| Vercel | The application is hosted on Vercel. Vercel Analytics and Speed Insights are used for usage and performance measurement. |
| Supabase | PostgreSQL stores application data; Supabase Auth handles accounts and Storage supports station photos. Public station information and reviewed contributions are distinct from private operational data. |
| Maps | The map UI uses Leaflet; it can use MapLibre for vector tiles. OpenStreetMap contributors supply map data and may provide address suggestions. The station detail panel can open external directions. |
| Mobile and offline | The application includes a service worker and an offline indicator, with tile downloading available for supported non-vector tile layers. Offline support is not a guarantee that all map areas or live statuses are available without a connection. |

## 3G/4G and accessibility

- Keep pages and guides light; avoid large screenshots or unnecessary media. The map provides lighter tile options and a satellite option; satellite imagery can require more data.
- Search and select a station before loading extra detail, and avoid repeated refreshes when a connection is slow.
- The map offers Arabic and English, RTL layout for Arabic, and an optional geolocation prompt. It defaults to Damascus when geolocation is declined. A position is not required merely to browse.
- Prefer useful, short descriptions and public landmarks; send a station link instead of an image when a link is sufficient.

This documentation deliberately omits credentials, internal infrastructure, private data structures and security rules. The canonical legal pages remain on [www.mahatta.sy](https://www.mahatta.sy): [Privacy Policy & Data Deletion](https://www.mahatta.sy/en/privacy-policy) and [Terms of Service](https://www.mahatta.sy/en/terms-of-service).
