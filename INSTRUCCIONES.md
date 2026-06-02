# Medidores360 — PWA Setup

## Archivos incluidos
- `index.html` — App principal
- `sw.js` — Service Worker (offline)
- `manifest.json` — Config de instalación como app

## Despliegue (3 opciones gratuitas)

### Opción A: Vercel (recomendado)
1. Crea cuenta en vercel.com
2. Arrastra la carpeta `medidores-pwa` al dashboard
3. En 30 segundos tienes una URL pública con HTTPS

### Opción B: Netlify
1. netlify.com → "Add new site" → "Deploy manually"
2. Arrastra la carpeta → URL lista

### Opción C: GitHub Pages
1. Sube los archivos a un repo GitHub
2. Settings → Pages → Deploy from main branch

> ⚠️ El Service Worker requiere HTTPS para funcionar. Cualquiera de las 3 opciones lo incluye gratis.

## Conectar Supabase

### 1. Crear tabla en Supabase
En el SQL Editor de tu proyecto, ejecuta:

```sql
create table lecturas (
  id bigint primary key generated always as identity,
  periodo text not null,
  depto text not null,
  agua_ant numeric default 0,
  agua_act numeric default 0,
  agua_consumo numeric default 0,
  gas_ant numeric default 0,
  gas_act numeric default 0,
  gas_consumo numeric default 0,
  cal_ant numeric default 0,
  cal_act numeric default 0,
  cal_consumo numeric default 0,
  total integer default 0,
  fecha text,
  created_at timestamptz default now()
);

-- Habilitar Row Level Security (opcional pero recomendado)
alter table lecturas enable row level security;

-- Permitir inserts desde la anon key
create policy "Allow insert" on lecturas for insert with check (true);
create policy "Allow select" on lecturas for select using (true);
```

### 2. Obtener credenciales
En tu proyecto Supabase: Settings → API
- Project URL → pegar en la app (Config → Supabase URL)
- anon/public key → pegar en Config → Anon Key

### 3. Probar
En la app: Config → botón "Probar conexión"

## Instalar en el teléfono

**Android (Chrome):**
1. Abre la URL de tu app en Chrome
2. Menú ··· → "Añadir a pantalla de inicio"

**iPhone (Safari):**
1. Abre la URL en Safari
2. Botón compartir → "Añadir a pantalla de inicio"

La app se instala como app nativa, funciona sin señal y sincroniza automáticamente al volver a tener internet.
