# Punto de venta · Rectoría del Templo de la Cruz

Punto de venta para celular. Registra las ventas de artículos religiosos, imprime el recibo en una mini impresora térmica Bluetooth de 58 mm y genera el corte del día.

- **Pantallas:** se publican gratis con GitHub Pages (este repositorio).
- **Base de datos:** Supabase, proyecto `punto-de-venta-lacruz`.

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `index.html` | Todas las pantallas (un solo archivo) |
| `config.js` | Dirección y llave pública del proyecto de Supabase |
| `supabase-esquema.sql` | Tablas, reglas de seguridad, funciones y usuarios iniciales (proyecto nuevo) |
| `supabase-actualizacion-egresos-cortes.sql` | Agrega egresos y cortes a una base que ya funciona (no borra nada) |
| `supabase-actualizacion-apartados.sql` | Agrega los apartados a una base que ya funciona (no borra nada) |
| `supabase-actualizacion-fondo.sql` | Agrega el fondo de caja inicial a una base que ya funciona (no borra nada) |
| `supabase-actualizacion-inventario.sql` | Crea el inventario de productos y carga los 64 artículos (no borra nada; se puede volver a ejecutar) |
| `supabase-actualizacion-inventario-2.sql` | Proveedores, fotos en Supabase Storage, movimientos y descuento de existencia al vender (no borra nada) |
| `supabase-actualizacion-inventario-3.sql` | Carga 35 artículos nuevos del 2 dic 2026: 27 Accesorios religiosos (TC-ACC-0001 a 0027) y 8 Cirios y velas (TC-CIR-0010 a 0017). No borra nada; se puede volver a ejecutar. Las fotos se suben después en Inventario ▸ «Subir fotos» |
| `supabase-actualizacion-inventario-4.sql` | Carga 62 artículos nuevos (registros 100 a 161): Pulseras TC-PUL-0001 a 0029, Llaveros TC-LLA-0001 a 0024, Libros TC-LIB-0001 a 0006, Collares TC-COL-0001, Veladoras TC-VEL-0001 y Bautismo TC-BAU-0001, con foto. También pone foto a los 35 del inventario 3 que no la tengan. No borra nada; se puede volver a ejecutar |
| `supabase-actualizacion-categorias-1.sql` | Pasa a «Pulseras» (3) y «Llaveros» (14) los artículos del inventario 3 que estaban en «Accesorios religiosos». Conserva sus códigos TC-ACC |
| `supabase-actualizacion-categorias-2.sql` | Pasa a «Collares» TC-ACC-0001 y 0015, y a «Pulseras» el decenario TC-ACC-0018. Conserva sus códigos |
| `supabase-actualizacion-categorias-3.sql` | Pasa los 6 cuadros (TC-ACC-0019 a 0024) a la categoría «Cuadros». Conserva sus códigos |
| `fotos/` | Fotos de los artículos de los inventarios 3 y 4 (nombre = código, .webp de 900 px). La caja las muestra directo desde GitHub Pages; una foto que se cambie desde la caja se guarda en Supabase Storage y reemplaza a esta |
| `sw.js`, `manifest.webmanifest`, `icon-*.png` | App instalable y carga instantánea en el celular |

## Entrar e instalar en el celular

1. Abre la dirección de GitHub Pages en **Chrome para Android**.
2. Menú ⋮ ▸ **Instalar app** (o **Agregar a la pantalla principal**). Queda con ícono propio, abre a pantalla completa y carga al instante aunque la señal esté lenta.

Usuarios: **Mauricio**, **Alejandro** y **Fabiola**. La contraseña inicial la tiene la encargada (no se publica aquí). Cada quien puede cambiarla en **Ajustes ▸ Mi contraseña**. Mientras la sesión siga abierta, el sistema entra directo a la caja.

## Conectar la mini impresora (Bluetooth, 58 mm)

1. Enciende la impresora.
2. En la caja toca el **ícono de impresora** (arriba) y elige la impresora en la lista de Chrome. El punto verde indica que está conectada.
3. Listo: cada venta se imprime y se corta sola. Se conecta una vez cada que abres el sistema.

Si la impresora no aparece o no imprime, usa el respaldo **RawBT**: instala la app gratuita RawBT de Play Store, vincúlala con la impresora y en el recibo toca **Imprimir con RawBT**. En **Ajustes ▸ Mini impresora** hay un ticket de prueba y la opción de imprimir o no cada venta automáticamente.

## Vender rápido

- **Productos con precio fijo** (Sal $20, Aceite $20, Microdosis $30, Recorte $20): un toque los agrega. El botón **−** del mosaico quita uno.
- **Productos sin precio fijo** (Misal, Cuadro y los demás): se abre un teclado numérico grande (no el del celular). Los últimos precios usados aparecen como botones **+ $50**: un toque y queda agregado.
- **Menú superior con íconos** (en todas las pantallas): Vender, Resumen, Corte del día, Corte mensual, Gastos, Apartados, Informes, Ajustes y **Cambiar de usuario** (muestra quién atiende; los tickets abiertos se conservan). En celular solo se ven los íconos.
- **Pantalla de venta**: a la izquierda el menú de productos con botones pequeños; a la derecha los tickets.
- **Varios tickets a la vez**: el botón **+** abre otro ticket (por ejemplo, para atender a otra persona mientras la primera decide). Toca la pestaña de un ticket para cambiarte a él. Los tickets abiertos se conservan aunque se cierre la app.
- En cada ticket se ve la lista de productos: **−/+** cambia la cantidad, el **lápiz** modifica el precio (y la cantidad) y el **bote de basura** elimina el producto. Al cobrar, el ticket se cierra y queda el siguiente.
- **Corona de adviento**: tiene dos precios. Al tocarla aparecen **+ $200** y **+ $250**; un toque agrega la que se vendió (también se puede escribir otro precio).
- **Cobrar**: en efectivo, un solo toque registra la venta: **Pago exacto** o el billete con que pagan (el botón ya muestra el cambio). **Otra cantidad** abre el teclado. Para transferencia o tarjeta, elige la pestaña y toca **Registrar**.
- **Después de cobrar** la caja queda lista para la siguiente venta. Un aviso verde muestra el folio y el cambio, con botones para ver el recibo o reimprimir.
- La venta se guarda al instante en el teléfono y se envía al servidor por detrás, así nunca esperas a la red. Arriba se ve el estado: ● verde **En línea** · ● amarillo **N por enviar** · ● rojo **Sin conexión**. Sin internet se sigue vendiendo y todo se envía solo al volver la señal.
- **☰ (arriba a la izquierda)**: resumen del día, últimas ventas, corte, ajustes y cerrar sesión.
- **Cancelar venta**: desde el recibo. Queda marcada como cancelada y no cuenta en el corte.
- **Listado del día**: el Resumen muestra solo las ventas de hoy. Cada día empieza un listado nuevo; las ventas anteriores quedan guardadas.

## Gastos

En el Resumen toca **Gastos ▸ Registrar gasto**: elige la categoría (Mercancía, Servicios, Limpieza, Papelería, Mantenimiento, Transporte, Comida, Donativo, Otros), escribe el monto en el teclado, un detalle opcional y cómo se pagó. Si salió **en efectivo de la caja**, se descuenta del efectivo en caja. Para cancelar un gasto, tócalo en la lista. También se pueden registrar gastos de días anteriores (hasta una semana) eligiendo el día.

## Apartados

En el Resumen toca **Apartados ▸ Nuevo apartado**: nombre, teléfono de contacto, artículo, precio total, anticipo y cómo pagó. Se imprime un comprobante para el cliente con lo pagado y lo que falta.

- **Abono**: abre el apartado (se puede buscar por nombre, teléfono o artículo) y toca **Abono**. El comprobante se vuelve a imprimir con todos los pagos.
- **Liquidar (finiquito)**: toca **Liquidar** con lo que falta. En ese momento el apartado **entra al corte del día como una venta por el precio completo** («Apartado: …»).
- **El anticipo y los abonos no entran al corte**: se guardan aparte, fuera de la caja. El día que se liquida, ese dinero se junta con el último pago. El corte del día muestra, solo como referencia, cuánto se recibió en anticipos y abonos y cuánto hay guardado aparte en total.
- Un abono capturado por error se cancela tocándolo en el apartado. Un apartado que no se va a liquidar se cancela con **Cancelar apartado** (lo recibido no entra a ningún corte).
- Botón de llamada y de WhatsApp al teléfono del cliente. CSV de todos los apartados.

## Cajón de dinero

El cajón se conecta con su cable (tipo teléfono, RJ11) al puerto de la impresora marcado «Cash drawer», «DK» o «Cajón». No se abre solo: la impresora, conectada por Bluetooth, le manda la señal.

- **Al cobrar en efectivo** el cajón se abre automáticamente (se puede desactivar en Ajustes ▸ Mini impresora).
- **Abrir cajón de dinero**: botón en el Resumen y en Ajustes, para abrirlo sin venta.
- Sin luz o sin impresora conectada se abre con su llave.

## Fondo de caja inicial

Al abrir, en el Resumen toca **Registrar** en «Fondo de caja inicial» y escribe con cuánto efectivo empieza la caja (hay botón para usar el mismo fondo del día anterior). Se puede corregir con **Cambiar** y registrar el de días anteriores (hasta 7 días) desde **Corte del día**.

- El fondo **no es venta ni ingreso**: no cambia el total vendido ni el neto.
- **Efectivo en caja = fondo inicial + ventas en efectivo − gastos en efectivo.** Es lo que debe haber en la caja al cerrar.
- El corte guarda el fondo del día y el ticket imprime «Fondo inicial» y «EFECTIVO EN CAJA». Si el fondo se corrige después del corte, aparece «Hubo cambios después del corte» para actualizarlo.

## Inventario de productos

Menú ▸ **Inventario**. Se cargó el 30/11/2026 con 64 artículos (55 imágenes religiosas y 9 de cirios y velas); 40 imágenes quedaron **por verificar** (falta nombre, existencia o precio).

- **Nuevo artículo**: nombre, categoría, precio, oferta, costo, altura, proveedor, código de barras del fabricante (opcional) y existencia inicial. El código se asigna solo (por ejemplo `TC-IMA-0056`).
- **Foto**: en la ficha del artículo, toca el cuadro de la foto para tomarla con la cámara o elegirla de la galería. Se reduce sola y se guarda en Supabase Storage (carpeta `fotos`).
- **Subir fotos**: selecciona varias fotos a la vez; cada archivo debe llamarse como el código del artículo (`TC-IMA-0041.webp`) y se acomoda solo.
- **Ficha del artículo**: en Inventario, toca un artículo; en la venta, toca el botón ⓘ de la foto (o clic derecho en la computadora). Muestra la foto grande, precio, oferta, existencia, proveedor, notas y código de barras. Al tocar la foto se ve en pantalla completa. Desde la ficha: **Agregar a la venta**, **Editar ficha** e **Imprimir etiqueta**. `Esc` cierra.
- **Entrada de mercancía** (suma piezas, con proveedor y nota) y **Conteo físico** (deja la existencia en lo contado). Cada movimiento queda registrado con quién, cuándo y por qué.
- **Vender**: en la pantalla de venta aparecen pestañas por categoría con fotos, precio y piezas disponibles. Cada venta descuenta la existencia; si se cancela la venta, se regresa. Si se vende algo sin existencia, avisa pero no impide la venta.
- Filtros: **Por verificar** y **Agotados**; búsqueda por nombre, código o categoría.

## Códigos de barras y lector

- **Etiquetas**: en Inventario ▸ **Etiquetas** (los artículos de la lista) o en la ficha de un artículo ▸ **Imprimir etiqueta**. Una por artículo o tantas como su existencia.
  - **Categorías**: desde Inventario ▸ Etiquetas se eligen una o varias categorías (botones **Todas** y **Ninguna**). Si el inventario estaba filtrado por una categoría, esa queda elegida.
  - **Hoja carta**, tres tamaños (se recuerda el último que usaste); también sirve papel normal para recortar:
    - **Normal**: 30 por hoja, 2.6 × 1 pulgadas (tipo 5160).
    - **Chica**: 60 por hoja, 1.75 × 0.66 pulgadas (tipo 5195).
    - **Mini**: 80 por hoja, 1.75 × 0.5 pulgadas (tipo 5167).
  - **Mini impresora**: una debajo de otra, con nombre, precio y código.
- El código de barras es Code 128 con el código del artículo sin guiones (`TC-IMA-0041` → `TCIMA0041`).
- **Lector** (USB o Bluetooth, modo teclado): en la pantalla de venta, escanea y el artículo se agrega al ticket. En Inventario, escanear abre la ficha; si el código no existe, abre un artículo nuevo con ese código de barras. También reconoce el código de barras del fabricante si se guardó en la ficha.

## Proveedores

Menú ▸ **Proveedores**: nombre, contacto, teléfono, correo, dirección y notas, con botones de llamar, WhatsApp y correo. En la ficha de cada artículo se elige su proveedor; la ficha del proveedor muestra qué artículos surte.

## Corte del día y corte mensual

- **Corte del día**: al cerrar la caja toca **Hacer corte de hoy**. Se guarda con tu nombre y la hora, y se imprime el ticket con ventas, gastos, neto y efectivo en caja (efectivo cobrado menos gastos pagados en efectivo). Si después hay otra venta, una cancelación o un gasto, el sistema avisa «Hubo cambios después del corte» para actualizarlo. Si un día se quedó sin corte, al día siguiente aparece el aviso en el Resumen.
- **Corte mensual**: total vendido, gastos, neto y efectivo neto del mes; tabla de cada día con su corte (✓ Hecho / Pendiente), totales por producto, forma de pago, usuario y categoría de gasto. Ticket imprimible y CSV de ventas y de gastos del mes.

## Ajustes

- **Productos y precios:** marca "Fijo" y pon el precio para que el producto se agregue con un toque.
- **Usuarios:** agregar personas (entran con la contraseña inicial), desactivarlas o restablecer su contraseña.
- **Reportes y respaldo:** CSV de ventas por rango de fechas (se abre en Excel) y respaldo completo `.json`. Haz un respaldo al menos una vez al mes.

## Supabase

- Ver las ventas directamente: Supabase ▸ **Table Editor** ▸ `ventas` y `partidas`.
- El plan gratis **pausa el proyecto si pasa una semana sin uso**. Si un día el sistema dice "Sin conexión" aunque haya internet, entra a supabase.com ▸ proyecto `punto-de-venta-lacruz` ▸ **Restore project**. Los datos no se pierden.
- Si algún día se crea un proyecto nuevo: en `supabase-esquema.sql` reemplaza `CAMBIA-ESTA-CONTRASENA` por la contraseña inicial, ejecútalo en **SQL Editor ▸ Run** (sin guardar esa versión en GitHub) y cambia la dirección y la llave en `config.js`.

## Actualizar las pantallas

Edita `index.html` en GitHub (ícono de lápiz ▸ **Commit changes**). GitHub Pages publica el cambio en uno o dos minutos. En el celular aparece el aviso «Hay una versión nueva · toca para actualizar». Las ventas no se tocan: viven en Supabase.
