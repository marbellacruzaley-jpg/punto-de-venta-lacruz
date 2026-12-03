-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: CATEGORÍAS (3)
--   · Cuadros (6): TC-ACC-0019 a TC-ACC-0024
--   · En «Accesorios religiosos» queda el escapulario TC-ACC-0016
-- Solo cambia la categoría; los códigos se conservan. Se puede volver a ejecutar sin efecto adicional.
-- =====================================================================

update public.inventario set categoria = 'Cuadros', actualizado = now()
 where codigo in ('TC-ACC-0019','TC-ACC-0020','TC-ACC-0021','TC-ACC-0022','TC-ACC-0023','TC-ACC-0024')
   and categoria <> 'Cuadros';

select categoria, count(*) as articulos, sum(existencia) as piezas,
       string_agg(codigo || ' ' || producto, ' | ' order by codigo) as detalle
  from public.inventario
 where categoria in ('Cuadros','Accesorios religiosos')
 group by categoria order by categoria;
