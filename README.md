# Inventario AIP 2026

Página web para administrar los bienes de AIP Secundaria, Aula Tecnológica Inglés y AIP Primaria.

## Archivos del sitio

GitHub Pages publica `index.html` junto con `INSIGNIA.png` y `config.js`, todos en la raíz del repositorio. `config.js` contiene la clave publicable de Supabase, preparada para usarse en el navegador; la protección del inventario depende de Supabase Auth y las políticas RLS descritas en `schema.sql`.

## Importante

No guardar ni subir a este repositorio las hojas Excel con el inventario. Los archivos `.xlsx`, `.xls` y `.csv` están excluidos mediante `.gitignore`.
