-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: CATEGORÍAS (2)
--   · Collares (2): TC-ACC-0001, TC-ACC-0015
--   · Pulseras (1): TC-ACC-0018 Decenario con imagen de Cristo
-- Solo cambia la categoría; los códigos se conservan. Se puede volver a ejecutar sin efecto adicional.
-- =====================================================================

update public.inventario set categoria = 'Collares', actualizado = now()
 where codigo in ('TC-ACC-0001','TC-ACC-0015') and categoria <> 'Collares';

update public.inventario set categoria = 'Pulseras', actualizado = now()
 where codigo = 'TC-ACC-0018' and categoria <> 'Pulseras';

select categoria, count(*) as articulos,
       string_agg(codigo || ' ' || producto, ' | ' order by codigo) filter (where codigo like 'TC-ACC-%') as articulos_acc
  from public.inventario
 where categoria in ('Collares','Pulseras','Accesorios religiosos')
 group by categoria order by categoria;
