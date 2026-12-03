-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: INVENTARIO (4) — 62 artículos nuevos (registros 100 a 161, 2 de diciembre de 2026)
--   · Pulseras  TC-PUL-0001 a 0029 (29)   · Llaveros  TC-LLA-0001 a 0024 (24)   · Libros  TC-LIB-0001 a 0006 (6)
--   · Collares  TC-COL-0001 · Veladoras TC-VEL-0001 · Bautismo TC-BAU-0001
-- Requiere haber ejecutado antes los archivos de inventario 1, 2 y 3.
-- Se ejecuta en SQL Editor ▸ Run. No borra ni cambia ventas, gastos, cortes, apartados ni artículos existentes.
-- Si se vuelve a ejecutar no duplica nada. Si alguno de estos códigos ya está ocupado por OTRO artículo,
-- se detiene sin cargar nada y dice cuál es.
--
-- Fotografías: viven en la carpeta fotos/ de este repositorio (se publican con la caja en GitHub Pages).
-- También asigna su foto a los 35 artículos del inventario 3 (TC-ACC-0001…0027, TC-CIR-0010…0017)
-- solo si todavía no tienen una; las fotos subidas desde la caja no se tocan.
-- =====================================================================

drop table if exists _inv4;
create temp table _inv4 (registro int, codigo text, producto text, categoria text, existencia numeric, unidad text,
                         precio numeric, precio_oferta numeric, foto text, notas text);
insert into _inv4 values
  (100,'TC-PUL-0001','Pulsera San Pedro con estampa','Pulseras',11,'pieza',45,null,'fotos/TC-PUL-0001.webp',null),
  (101,'TC-COL-0001','Collar con crucifijo negro','Collares',4,'pieza',40,null,'fotos/TC-COL-0001.webp',null),
  (102,'TC-PUL-0002','Pulsera Divino Niño con estampa','Pulseras',1,'pieza',45,null,'fotos/TC-PUL-0002.webp',null),
  (103,'TC-PUL-0003','Pulsera beige con cruz roja','Pulseras',17,'pieza',40,null,'fotos/TC-PUL-0003.webp',null),
  (104,'TC-PUL-0004','Pulsera Sagrados Corazones','Pulseras',2,'pieza',45,null,'fotos/TC-PUL-0004.webp',null),
  (105,'TC-PUL-0005','Decenario San Miguel','Pulseras',10,'pieza',45,null,'fotos/TC-PUL-0005.webp',null),
  (106,'TC-PUL-0006','Decenario San Judas','Pulseras',2,'pieza',50,null,'fotos/TC-PUL-0006.webp',null),
  (107,'TC-PUL-0007','Decenario madera con cruz','Pulseras',46,'pieza',40,null,'fotos/TC-PUL-0007.webp',null),
  (108,'TC-PUL-0008','Pulsera decenario amarilla','Pulseras',4,'pieza',30,null,'fotos/TC-PUL-0008.webp',null),
  (109,'TC-PUL-0009','Pulsera decenario cristal','Pulseras',2,'pieza',30,null,'fotos/TC-PUL-0009.webp',null),
  (110,'TC-PUL-0010','Pulsera San Benito tres medallas','Pulseras',3,'pieza',60,null,'fotos/TC-PUL-0010.webp',null),
  (111,'TC-PUL-0011','Pulsera San Benito fucsia','Pulseras',7,'pieza',60,null,'fotos/TC-PUL-0011.webp',null),
  (112,'TC-PUL-0012','Pulsera San Benito azul rey','Pulseras',12,'pieza',60,null,'fotos/TC-PUL-0012.webp',null),
  (113,'TC-PUL-0013','Pulsera negra San Benito','Pulseras',9,'pieza',20,null,'fotos/TC-PUL-0013.webp',null),
  (114,'TC-PUL-0014','Pulsera San Benito morada','Pulseras',9,'pieza',60,null,'fotos/TC-PUL-0014.webp','Descripción visual; nombre original no recuperado'),
  (115,'TC-PUL-0015','Pulsera negra de cordón con medallas','Pulseras',2,'pieza',50,null,'fotos/TC-PUL-0015.webp','Descripción visual; nombre original no recuperado'),
  (116,'TC-PUL-0016','Pulsera negra de cuentas con cordón ajustable','Pulseras',5,'pieza',45,null,'fotos/TC-PUL-0016.webp','Descripción visual; nombre original no recuperado'),
  (117,'TC-PUL-0017','Pulsera de cuentas azul turquesa','Pulseras',2,'pieza',35,null,'fotos/TC-PUL-0017.webp','Descripción visual; nombre original no recuperado'),
  (118,'TC-PUL-0018','Pulsera San Benito naranja','Pulseras',14,'pieza',60,null,'fotos/TC-PUL-0018.webp',null),
  (119,'TC-PUL-0019','Pulsera San Benito turquesa','Pulseras',11,'pieza',60,null,'fotos/TC-PUL-0019.webp',null),
  (120,'TC-PUL-0020','Pulsera roja de nudos','Pulseras',3,'pieza',30,null,'fotos/TC-PUL-0020.webp',null),
  (121,'TC-PUL-0021','Pulsera roja San Benito','Pulseras',9,'pieza',20,null,'fotos/TC-PUL-0021.webp',null),
  (122,'TC-PUL-0022','Pulsera roja siete nudos','Pulseras',33,'pieza',20,null,'fotos/TC-PUL-0022.webp',null),
  (123,'TC-VEL-0001','Caja de veladoras Divina Providencia','Veladoras',33,'caja',140,null,'fotos/TC-VEL-0001.webp',null),
  (124,'TC-BAU-0001','Kit de bautismo en caja','Bautismo',4,'pieza',280,null,'fotos/TC-BAU-0001.webp',null),
  (125,'TC-LIB-0001','Biblia Latinoamericana blanca','Libros',12,'pieza',260,null,'fotos/TC-LIB-0001.webp',null),
  (126,'TC-LIB-0002','Biblia Latinoamericana letra grande','Libros',1,'pieza',530,null,'fotos/TC-LIB-0002.webp',null),
  (127,'TC-LIB-0003','Biblia infantil','Libros',1,'pieza',380,null,'fotos/TC-LIB-0003.webp',null),
  (128,'TC-LIB-0004','Biblia de Jerusalén quinta edición','Libros',3,'pieza',660,null,'fotos/TC-LIB-0004.webp',null),
  (129,'TC-LLA-0001','Llavero denario San Benito azul celeste','Llaveros',19,'pieza',35,null,'fotos/TC-LLA-0001.webp',null),
  (130,'TC-LIB-0005','Misal anual 2027 ciclo B','Libros',62,'pieza',85,null,'fotos/TC-LIB-0005.webp',null),
  (131,'TC-LIB-0006','Libro Contra el mal','Libros',1,'pieza',295,null,'fotos/TC-LIB-0006.webp',null),
  (132,'TC-LLA-0002','Llavero denario negro con crucifijo dorado','Llaveros',5,'pieza',35,null,'fotos/TC-LLA-0002.webp',null),
  (133,'TC-LLA-0003','Llavero denario San Benito ámbar','Llaveros',28,'pieza',35,null,'fotos/TC-LLA-0003.webp',null),
  (134,'TC-LLA-0004','Llavero denario San Benito blanco','Llaveros',22,'pieza',35,null,'fotos/TC-LLA-0004.webp',null),
  (135,'TC-LLA-0005','Llavero denario San Benito blanco y negro','Llaveros',17,'pieza',35,null,'fotos/TC-LLA-0005.webp',null),
  (136,'TC-LLA-0006','Llavero denario blanco aperlado','Llaveros',25,'pieza',35,null,'fotos/TC-LLA-0006.webp',null),
  (137,'TC-LLA-0007','Llavero denario Guadalupe verde y amarillo','Llaveros',13,'pieza',35,null,'fotos/TC-LLA-0007.webp',null),
  (138,'TC-LLA-0008','Llavero cruz San Benito','Llaveros',2,'pieza',30,null,'fotos/TC-LLA-0008.webp',null),
  (139,'TC-LLA-0009','Llavero cruz calada San Benito dorada','Llaveros',12,'pieza',30,null,'fotos/TC-LLA-0009.webp',null),
  (140,'TC-LLA-0010','Llavero San Judas con cuentas','Llaveros',8,'pieza',40,null,'fotos/TC-LLA-0010.webp',null),
  (141,'TC-LLA-0011','Llavero crucifijo metálico','Llaveros',11,'pieza',30,null,'fotos/TC-LLA-0011.webp',null),
  (142,'TC-LLA-0012','Llavero Guadalupe bicolor','Llaveros',18,'pieza',40,null,'fotos/TC-LLA-0012.webp',null),
  (143,'TC-LLA-0013','Llavero San Judas México','Llaveros',29,'pieza',40,null,'fotos/TC-LLA-0013.webp',null),
  (144,'TC-PUL-0023','Pulsera blanca verde y amarilla con dije','Pulseras',30,'pieza',50,null,'fotos/TC-PUL-0023.webp',null),
  (145,'TC-LLA-0014','Llavero medalla redonda San Benito','Llaveros',16,'pieza',40,null,'fotos/TC-LLA-0014.webp',null),
  (146,'TC-LLA-0015','Llavero San Miguel bicolor','Llaveros',16,'pieza',40,null,'fotos/TC-LLA-0015.webp',null),
  (147,'TC-LLA-0016','Llavero San Benito ovalado bicolor','Llaveros',23,'pieza',40,null,'fotos/TC-LLA-0016.webp',null),
  (148,'TC-LLA-0017','Llavero Guadalupe ovalado verde','Llaveros',28,'pieza',40,null,'fotos/TC-LLA-0017.webp',null),
  (149,'TC-PUL-0024','Pulsera cuentas beige con crucifijo','Pulseras',10,'pieza',40,null,'fotos/TC-PUL-0024.webp',null),
  (150,'TC-LLA-0018','Llavero San Benito madera redonda','Llaveros',4,'pieza',40,null,'fotos/TC-LLA-0018.webp',null),
  (151,'TC-LLA-0019','Llavero San Miguel figura metálica','Llaveros',28,'pieza',40,null,'fotos/TC-LLA-0019.webp',null),
  (152,'TC-LLA-0020','Llavero Guadalupe dorado con pedrería','Llaveros',10,'pieza',35,null,'fotos/TC-LLA-0020.webp',null),
  (153,'TC-LLA-0021','Llavero cruz calada San Judas','Llaveros',7,'pieza',30,null,'fotos/TC-LLA-0021.webp',null),
  (154,'TC-PUL-0025','Decenario rosa con dije de hoja','Pulseras',9,'pieza',35,null,'fotos/TC-PUL-0025.webp',null),
  (155,'TC-LLA-0022','Llavero crucifijo de madera','Llaveros',21,'pieza',40,null,'fotos/TC-LLA-0022.webp',null),
  (156,'TC-LLA-0023','Llavero denario transparente con dije','Llaveros',18,'pieza',35,null,'fotos/TC-LLA-0023.webp',null),
  (157,'TC-PUL-0026','Decenario de medallas religiosas','Pulseras',11,'pieza',45,null,'fotos/TC-PUL-0026.webp',null),
  (158,'TC-PUL-0027','Pulsera madera clara con cruz','Pulseras',10,'pieza',40,null,'fotos/TC-PUL-0027.webp',null),
  (159,'TC-PUL-0028','Pulsera madera café con crucifijo','Pulseras',10,'pieza',40,null,'fotos/TC-PUL-0028.webp',null),
  (160,'TC-LLA-0024','Llavero ovalado Divino Niño Jesús','Llaveros',101,'pieza',40,null,'fotos/TC-LLA-0024.webp',null),
  (161,'TC-PUL-0029','Pulsera ajustable de madera con cruz','Pulseras',14,'pieza',40,null,'fotos/TC-PUL-0029.webp',null);

do $$
declare v text;
begin
  select string_agg(i.codigo || ' (' || i.producto || ')', ', ') into v
    from public.inventario i join _inv4 d using (codigo) where i.producto is distinct from d.producto;
  if v is not null then
    raise exception 'Estos códigos ya existen con otro artículo: %. No se cargó nada; avisa para asignar otros códigos.', v;
  end if;
end $$;

with nuevos as (
  insert into public.inventario (codigo, producto, categoria, existencia, unidad, precio, precio_oferta, foto, notas)
  select codigo, producto, categoria, existencia, unidad, precio, precio_oferta, foto, notas from _inv4
  on conflict (codigo) do nothing
  returning codigo, existencia
)
insert into public.inventario_movs (codigo, tipo, cantidad, existencia, motivo, usuario)
select codigo, 'entrada', existencia, existencia, 'Alta del artículo (inventario registros 100-161)', 'Fabiola'
  from nuevos where existencia is not null;

-- Fotos del inventario 3 que aún no tienen foto
update public.inventario set foto = 'fotos/' || codigo || '.webp', actualizado = now()
 where foto is null and codigo in ('TC-ACC-0001', 'TC-ACC-0002', 'TC-ACC-0003', 'TC-ACC-0004', 'TC-ACC-0005', 'TC-ACC-0006', 'TC-ACC-0007', 'TC-ACC-0008', 'TC-ACC-0009', 'TC-ACC-0010', 'TC-ACC-0011', 'TC-ACC-0012', 'TC-ACC-0013', 'TC-ACC-0014', 'TC-ACC-0015', 'TC-ACC-0016', 'TC-ACC-0017', 'TC-ACC-0018', 'TC-ACC-0019', 'TC-ACC-0020', 'TC-ACC-0021', 'TC-ACC-0022', 'TC-ACC-0023', 'TC-ACC-0024', 'TC-ACC-0025', 'TC-ACC-0026', 'TC-ACC-0027', 'TC-CIR-0010', 'TC-CIR-0011', 'TC-CIR-0012', 'TC-CIR-0013', 'TC-CIR-0014', 'TC-CIR-0015', 'TC-CIR-0016', 'TC-CIR-0017');

select 'inventario 4 listo' as resultado,
       (select count(*) from public.inventario i join _inv4 d using (codigo)) as cargados_de_62,
       (select count(*) from public.inventario) as articulos_total,
       (select coalesce(sum(i.existencia * i.precio), 0) from public.inventario i join _inv4 d using (codigo)) as importe_nuevos,
       (select count(*) from public.inventario where codigo in ('TC-ACC-0001', 'TC-ACC-0002', 'TC-ACC-0003', 'TC-ACC-0004', 'TC-ACC-0005', 'TC-ACC-0006', 'TC-ACC-0007', 'TC-ACC-0008', 'TC-ACC-0009', 'TC-ACC-0010', 'TC-ACC-0011', 'TC-ACC-0012', 'TC-ACC-0013', 'TC-ACC-0014', 'TC-ACC-0015', 'TC-ACC-0016', 'TC-ACC-0017', 'TC-ACC-0018', 'TC-ACC-0019', 'TC-ACC-0020', 'TC-ACC-0021', 'TC-ACC-0022', 'TC-ACC-0023', 'TC-ACC-0024', 'TC-ACC-0025', 'TC-ACC-0026', 'TC-ACC-0027', 'TC-CIR-0010', 'TC-CIR-0011', 'TC-CIR-0012', 'TC-CIR-0013', 'TC-CIR-0014', 'TC-CIR-0015', 'TC-CIR-0016', 'TC-CIR-0017') and foto is not null) as inv3_con_foto_de_35,
       (select count(*) from public.ventas) as ventas_intactas;

drop table if exists _inv4;
