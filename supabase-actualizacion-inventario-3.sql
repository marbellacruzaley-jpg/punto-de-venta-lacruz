-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: INVENTARIO (3) — 35 artículos nuevos del 2 de diciembre de 2026
--   · 27 Accesorios religiosos (TC-ACC-0001 a TC-ACC-0027): collares, pulseras, llaveros, decenarios, escapulario y cuadros
--   ·  8 Cirios y velas       (TC-CIR-0010 a TC-CIR-0017)
-- Requiere haber ejecutado antes supabase-actualizacion-inventario.sql y supabase-actualizacion-inventario-2.sql.
-- Se ejecuta en SQL Editor ▸ Run. No borra ni cambia ventas, gastos, cortes, apartados ni los artículos que ya existen.
-- Si se vuelve a ejecutar no duplica nada: los códigos que ya estén se dejan como están.
-- Cada artículo nuevo queda con su existencia inicial registrada como entrada («Alta del artículo») en inventario_movs.
--
-- Fotografías: después de ejecutar este archivo, en la caja entra a Inventario ▸ «Subir fotos» y elige
-- las 35 fotos (TC-ACC-0001.webp … TC-CIR-0017.webp). El nombre del archivo es el código, así que cada
-- foto se asigna sola a su artículo.
-- =====================================================================

with datos (codigo, producto, categoria, existencia, unidad, precio, precio_oferta) as (values
  ('TC-ACC-0001','Collar con placa de cruz cristiana','Accesorios religiosos',4,'pieza',45,null),
  ('TC-ACC-0002','Pulsera ajustable del Sagrado Corazón','Accesorios religiosos',3,'pieza',50,null),
  ('TC-ACC-0003','Pulsera aperlada de la Virgen Milagrosa','Accesorios religiosos',16,'pieza',50,null),
  ('TC-ACC-0004','Llavero decenario de San Benito','Accesorios religiosos',10,'pieza',40,null),
  ('TC-ACC-0005','Llavero de San Judas Tadeo','Accesorios religiosos',9,'pieza',35,null),
  ('TC-ACC-0006','Llavero de pez cristiano (Ichthys) Jesús','Accesorios religiosos',10,'pieza',30,null),
  ('TC-ACC-0007','Llavero ovalado de la Santísima Trinidad','Accesorios religiosos',10,'pieza',40,null),
  ('TC-ACC-0008','Llavero decenario aperlado blanco con dorado','Accesorios religiosos',19,'pieza',35,null),
  ('TC-ACC-0009','Llavero decenario ámbar con crucifijo dorado','Accesorios religiosos',10,'pieza',35,null),
  ('TC-ACC-0010','Llavero decenario blanco con San Judas Tadeo','Accesorios religiosos',19,'pieza',35,null),
  ('TC-ACC-0011','Llavero crucifijo de San Benito dorado','Accesorios religiosos',17,'pieza',45,null),
  ('TC-ACC-0012','Llavero ovalado de San Judas Tadeo','Accesorios religiosos',4,'pieza',25,null),
  ('TC-ACC-0013','Llavero cruz plateada con piedras ámbar','Accesorios religiosos',2,'pieza',30,null),
  ('TC-ACC-0014','Llavero crucifijo de San Benito bicolor','Accesorios religiosos',19,'pieza',50,null),
  ('TC-ACC-0015','Collar con cruz de cuentas azules','Accesorios religiosos',10,'pieza',35,null),
  ('TC-ACC-0016','Escapulario de San Benito morado','Accesorios religiosos',6,'pieza',60,null),
  ('TC-ACC-0017','Pulsera decenario de cuentas oscuras','Accesorios religiosos',4,'pieza',65,null),
  ('TC-ACC-0018','Decenario con imagen de Cristo','Accesorios religiosos',33,'pieza',25,null),
  ('TC-ACC-0019','Cuadro de San Benito','Accesorios religiosos',8,'pieza',20,null),
  ('TC-ACC-0020','Cuadro de San Benito con oración','Accesorios religiosos',7,'pieza',25,null),
  ('TC-ACC-0021','Cuadro de San Judas Tadeo','Accesorios religiosos',8,'pieza',25,null),
  ('TC-ACC-0022','Cuadro de medallas de San Benito','Accesorios religiosos',7,'pieza',25,null),
  ('TC-ACC-0023','Cuadro de María Rosa Mística','Accesorios religiosos',8,'pieza',25,null),
  ('TC-ACC-0024','Cuadro de la Virgen de los Milagros','Accesorios religiosos',9,'pieza',25,null),
  ('TC-ACC-0025','Llavero de ángel verde','Accesorios religiosos',7,'pieza',25,null),
  ('TC-ACC-0026','Llavero ovalado de la Virgen de Guadalupe','Accesorios religiosos',3,'pieza',35,null),
  ('TC-ACC-0027','Llavero circular de San Judas Tadeo rojo','Accesorios religiosos',2,'pieza',25,null),
  ('TC-CIR-0010','Cirio decorado de la Virgen de Guadalupe','Cirios y velas',11,'pieza',450,null),
  ('TC-CIR-0011','Cirio con cruz JHS y Cordero','Cirios y velas',3,'pieza',590,null),
  ('TC-CIR-0012','Vela del Señor de la Divina Misericordia','Cirios y velas',84,'pieza',15,null),
  ('TC-CIR-0013','Vela del Sagrado Corazón de Jesús','Cirios y velas',74,'pieza',15,null),
  ('TC-CIR-0014','Vela de San Miguel Arcángel','Cirios y velas',104,'pieza',15,null),
  ('TC-CIR-0015','Vela con cruz y símbolos pascuales','Cirios y velas',94,'pieza',15,null),
  ('TC-CIR-0016','Vela de la Virgen de Guadalupe','Cirios y velas',92,'pieza',15,null),
  ('TC-CIR-0017','Vela de San Judas Tadeo','Cirios y velas',4,'pieza',15,null)
),
nuevos as (
  insert into public.inventario (codigo, producto, categoria, existencia, unidad, precio, precio_oferta)
  select codigo, producto, categoria, existencia::numeric, unidad, precio::numeric, precio_oferta::numeric from datos
  on conflict (codigo) do nothing
  returning codigo, existencia
)
insert into public.inventario_movs (codigo, tipo, cantidad, existencia, motivo, usuario)
select codigo, 'entrada', existencia, existencia, 'Alta del artículo (inventario 2 dic 2026)', 'Fabiola'
  from nuevos where existencia is not null;

select 'inventario 3 listo' as resultado,
       (select count(*) from public.inventario where codigo like 'TC-ACC-%') as accesorios,
       (select count(*) from public.inventario where codigo between 'TC-CIR-0010' and 'TC-CIR-0017') as cirios_nuevos,
       (select count(*) from public.inventario) as articulos_total,
       (select coalesce(sum(existencia * precio), 0) from public.inventario
         where codigo like 'TC-ACC-%' or codigo between 'TC-CIR-0010' and 'TC-CIR-0017') as importe_nuevos,
       (select count(*) from public.ventas) as ventas_intactas;
