-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: CATEGORÍAS — pulseras y llaveros del inventario 3 pasan a su propia categoría
--   · Pulseras (3): TC-ACC-0002, TC-ACC-0003, TC-ACC-0017
--   · Llaveros (14): TC-ACC-0004 a TC-ACC-0014, TC-ACC-0025 a TC-ACC-0027
-- Solo cambia la categoría. Los códigos se conservan para no afectar ventas, movimientos ni reportes.
-- Se puede volver a ejecutar sin efecto adicional.
-- =====================================================================

update public.inventario set categoria = 'Pulseras', actualizado = now()
 where codigo in ('TC-ACC-0002','TC-ACC-0003','TC-ACC-0017') and categoria <> 'Pulseras';

update public.inventario set categoria = 'Llaveros', actualizado = now()
 where codigo in ('TC-ACC-0004','TC-ACC-0005','TC-ACC-0006','TC-ACC-0007','TC-ACC-0008','TC-ACC-0009','TC-ACC-0010',
                  'TC-ACC-0011','TC-ACC-0012','TC-ACC-0013','TC-ACC-0014','TC-ACC-0025','TC-ACC-0026','TC-ACC-0027')
   and categoria <> 'Llaveros';

select categoria, count(*) as articulos, sum(existencia) as piezas,
       string_agg(codigo, ', ' order by codigo) filter (where codigo like 'TC-ACC-%') as codigos_acc
  from public.inventario
 where categoria in ('Pulseras','Llaveros','Accesorios religiosos')
 group by categoria order by categoria;
