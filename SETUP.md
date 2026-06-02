# Medidores360 v2 — Setup

## Archivos
- `index.html` — App completa
- `sw.js` — Service Worker (offline)
- `manifest.json` — Instalación como app

## Roles y permisos

| Pantalla       | Conserje | Mayordomo | Administración | Comité |
|----------------|----------|-----------|----------------|--------|
| Panel inicio   | ✅        | ✅         | ✅              | ✅      |
| Capturar       | ✅        | ✅         | ✅              | ✅      |
| Editar/eliminar| ❌        | ❌         | ✅              | ✅      |
| Historial      | ❌        | ❌         | ✅              | ✅      |
| Reporte/envío  | ❌        | ❌         | ✅              | ✅      |
| Configuración  | ❌        | ❌         | ✅              | ✅      |

**PINs por defecto (cambia en Config → Usuarios):**
- Conserje: 1111
- Mayordomo: 1111
- Administración: 1111
- Comité: 1111

## Supabase — SQL tabla

```sql
create table lecturas (
  id bigint primary key generated always as identity,
  periodo text, depto text,
  agua_ant numeric, agua_act numeric, agua_c numeric,
  gas_ant numeric, gas_act numeric, gas_c numeric,
  cal_ant numeric, cal_act numeric, cal_c numeric,
  total integer, fecha text,
  ingresado_por text, rol_usuario text,
  created_at timestamptz default now()
);
alter table lecturas enable row level security;
create policy "insert" on lecturas for insert with check (true);
create policy "select" on lecturas for select using (true);
```

## Despliegue gratuito (requiere HTTPS para PWA)
1. **Netlify**: netlify.com → arrastra la carpeta
2. **Vercel**: vercel.com → importa la carpeta
3. **GitHub Pages**: sube a repo → Settings → Pages

## Envío a residentes
- **WhatsApp**: abre wa.me con el mensaje pre-armado listo para enviar
- **Email**: abre el cliente de correo (Gmail, Outlook, etc.) con asunto y cuerpo pre-llenados
- Registra contactos en: Config → Residentes
