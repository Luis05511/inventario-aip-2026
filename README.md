# Inventario AIP 2026

Página web para administrar los bienes de AIP Secundaria, Aula Tecnológica Inglés y AIP Primaria.

## Publicación

Es un sitio estático: `index.html`, `logo/` y `supabase/` deben permanecer en la raíz publicada. La base de datos usa Supabase Auth y Row Level Security. Ejecuta `schema.sql` en el SQL Editor de Supabase antes de iniciar sesión.

La clave `sb_publishable` de `supabase/config.js` está diseñada para mostrarse en el navegador. La protección de la información depende de las políticas RLS y de que los registros públicos estén desactivados en Supabase. Nunca agregues una clave `sb_secret`, `service_role` ni contraseñas al sitio.

## Importante

No guardar ni subir a este repositorio las hojas Excel con el inventario. El archivo de Excel está excluido mediante `.gitignore`.
