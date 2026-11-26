# Conectar Inventario AIP a Supabase

La página ya tiene configurados el Project ID y la clave publicable. La clave publicable puede aparecer en la página web; las políticas RLS de `schema.sql` restringen los datos a cuentas autenticadas. No se debe publicar ninguna contraseña, `Secret key` ni `service_role`.

## Preparar la base de datos

1. Entra al panel de Supabase y abre el proyecto `btzyitakwjwttfxufnbw`.
2. Abre **SQL Editor** y crea una consulta nueva.
3. Copia todo el contenido del archivo `schema.sql`, pégalo y pulsa **Run**. Si ya ejecutaste una versión anterior, vuelve a ejecutar el archivo actualizado: crea también el marcador necesario para proteger la primera migración del inventario.
4. En **Authentication > Sign In / Providers**, desactiva **Allow new users to sign up**, para que nadie pueda registrarse por su cuenta.
5. En **Authentication > Users**, pulsa **Add user** y crea el correo y contraseña que usarás para entrar al inventario. No compartas la contraseña.

## Primera conexión

Abre la página publicada y entra con ese correo y contraseña. Si el inventario de este navegador todavía no existe en la base de datos, la página lo copiará a Supabase. Si ya hay datos en la nube, esos serán los que se mostrarán; antes se guarda una copia local previa en el navegador bajo la clave `aip-inventory-local-backup-before-cloud`.

Para publicar la web, usa GitHub solo con los archivos de la página y la carpeta `logo`. No subas `Inventario_AIP_2026.xlsx` ni otro Excel que contenga el inventario. El Excel debe conservarse como copia local.
