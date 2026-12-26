# Cómo actualizar la tienda (luisvanegas15-wq.github.io)

La tienda está lista para producción. Para los cambios de cada mes solo se tocan estos puntos.

| Qué quieres cambiar | Dónde está | Qué se edita |
| --- | --- | --- |
| Seguridad (cabeceras) | `_headers` | No tocar salvo que se agregue un servicio nuevo |
| Agregar o cambiar una app | `index.html`, bloque `const APPS = [...]` | Copiar un bloque `{n:"...", cat:"...", ...}` y cambiar nombre, categoría, descripción, precio y enlaces |
| Imagen o ícono de una app | Archivos `*.jpg` y `*-icon.png` en la raíz | Subir el archivo con el mismo estilo de nombre |
| Plantillas de Excel | `index.html`, sección `id="plantillas"` | Una tarjeta por plantilla |
| Reseñas | Panel `admin-resenas.html` | Se aprueban ahí; no se edita código |
| Preguntas frecuentes | `index.html`, sección `id="faq"` | Un bloque `<details>` por pregunta |
| Términos o privacidad | `terminos.html` y `privacidad.html` | Cambiar también la fecha "Vigente desde" |
| Una página nueva | Agregarla en `sitemap.xml` con su fecha | Para que Google la encuentre |

## Reglas para que no se dañe

1. Los colores de marca están en `:root` al inicio del `<style>` (mango y azul). No agregar colores morados ni degradados.
2. Toda app nueva necesita: descripción clara, precio en pesos, modalidad (pago único, licencia anual o suscripción) y si tiene prueba gratis.
   Estados: `venta` (precio y botón Comprar), `prueba` (funciona, aún sin precio: solo «Probar gratis») y `pronto` (en camino).
3. Después de cada cambio, revisa en el celular: el catálogo, los botones de compra, las calculadoras y el formulario de reseñas.
