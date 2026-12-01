-- =====================================================================
-- PUNTO DE VENTA · Rectoría del Templo de la Cruz
-- Actualización: INVENTARIO DE PRODUCTOS (64 artículos con fotografía)
-- Se ejecuta UNA vez en SQL Editor ▸ Run. No borra ni cambia ventas, gastos, cortes ni apartados.
-- Las fotografías están en la carpeta fotos/ del repositorio (se publican junto con la caja).
-- Si se vuelve a ejecutar, actualiza los datos de estos 64 códigos sin duplicarlos.
-- =====================================================================

create table if not exists public.inventario (
  codigo           text primary key,
  producto         text not null,
  categoria        text not null,
  altura_cm        numeric(6,1),
  existencia       numeric(10,2) check (existencia is null or existencia >= 0),
  unidad           text not null default 'pieza',
  precio           numeric(12,2) check (precio is null or precio >= 0),
  precio_oferta    numeric(12,2) check (precio_oferta is null or precio_oferta >= 0),
  foto             text,
  notas            text,
  activo           boolean not null default true,
  creado           timestamptz not null default now(),
  actualizado      timestamptz not null default now()
);
alter table public.inventario enable row level security;
revoke all on public.inventario from anon;
revoke insert, update, delete, truncate on public.inventario from authenticated;
grant select on public.inventario to authenticated;
do $$ begin
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'inventario' and policyname = 'leer_inventario') then
    create policy leer_inventario on public.inventario for select to authenticated using (public.es_activo());
  end if;
end $$;

insert into public.inventario (codigo, producto, categoria, altura_cm, existencia, unidad, precio, precio_oferta, foto, notas) values
('TC-IMA-0001','Sagrada Familia','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0001.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0002','San Martín Caballero','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0002.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0003','Virgen de Guadalupe','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0003.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0004','San Judas Tadeo','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0004.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0005','San José','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0005.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0006','Virgen María','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0006.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0007','Virgen María','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0007.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0008','Jesús','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0008.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0009','San Benito','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0009.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0010','Jesús','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0010.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0011','San Judas Tadeo','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0011.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0012','San Judas Tadeo','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0012.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0013','Virgen Dolorosa','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0013.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0014','Santa religiosa','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0014.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0015','Virgen con Niño','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0015.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0016','Divina Misericordia','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0016.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0017','Virgen Desatanudos','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0017.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0018','Virgen María','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0018.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0019','San Benito','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0019.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0020','Sagrado Corazón de Jesús','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0020.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0021','San José dormido','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0021.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0022','San José dormido','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0022.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0023','Divino Niño','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0023.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0024','Sagrado Corazón de Jesús','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0024.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0025','Virgen de Guadalupe','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0025.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0026','Jesús','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0026.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0027','San Antonio de Padua','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0027.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0028','Virgen Desatanudos','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0028.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0029','Arcángel','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0029.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0030','San Miguel Arcángel','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0030.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0031','Arcángel','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0031.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0032','Virgen de Guadalupe','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0032.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0033','San Benito','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0033.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0034','San José dormido','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0034.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0035','Sagrada Familia','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0035.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0036','San Miguel Arcángel','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0036.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0037','Virgen con Niño','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0037.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0038','Santo religioso','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0038.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0039','Virgen María','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0039.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0040','Santo religioso','Imágenes religiosas',null,null,'pieza',null,null,'fotos/TC-IMA-0040.webp','Identificación visual provisional; verificar nombre, cantidad y precio'),
('TC-IMA-0041','Cristo resucitado, brazos abiertos','Imágenes religiosas',30,2,'pieza',260,null,'fotos/TC-IMA-0041.webp',null),
('TC-IMA-0042','Cristo resucitado con estandarte','Imágenes religiosas',30,2,'pieza',290,null,'fotos/TC-IMA-0042.webp',null),
('TC-IMA-0043','San Charbel','Imágenes religiosas',30,1,'pieza',290,null,'fotos/TC-IMA-0043.webp',null),
('TC-IMA-0044','Virgen Desatanudos','Imágenes religiosas',20,2,'pieza',130,null,'fotos/TC-IMA-0044.webp',null),
('TC-IMA-0045','San José Sánchez del Río, recostado','Imágenes religiosas',null,1,'pieza',220,180,'fotos/TC-IMA-0045.webp',null),
('TC-IMA-0046','Sagrada Familia','Imágenes religiosas',20,2,'pieza',140,null,'fotos/TC-IMA-0046.webp',null),
('TC-IMA-0047','Virgen Dolorosa','Imágenes religiosas',20,4,'pieza',120,null,'fotos/TC-IMA-0047.webp',null),
('TC-IMA-0048','Virgen María Pewter','Imágenes religiosas',null,1,'pieza',150,null,'fotos/TC-IMA-0048.webp',null),
('TC-IMA-0049','San Benito','Imágenes religiosas',null,1,'pieza',230,null,'fotos/TC-IMA-0049.webp',null),
('TC-IMA-0050','San Martín Caballero','Imágenes religiosas',null,1,'pieza',250,null,'fotos/TC-IMA-0050.webp',null),
('TC-IMA-0051','Sagrado Corazón de Jesús','Imágenes religiosas',null,1,'pieza',290,null,'fotos/TC-IMA-0051.webp',null),
('TC-IMA-0052','Ángeles custodios (par)','Imágenes religiosas',null,2,'par',320,null,'fotos/TC-IMA-0052.webp',null),
('TC-IMA-0053','San José Sánchez del Río, de pie','Imágenes religiosas',null,1,'pieza',220,null,'fotos/TC-IMA-0053.webp',null),
('TC-IMA-0054','Cristo Nazareno','Imágenes religiosas',null,1,'pieza',200,null,'fotos/TC-IMA-0054.webp',null),
('TC-IMA-0055','Virgen de la Salud','Imágenes religiosas',null,2,'pieza',250,null,'fotos/TC-IMA-0055.webp',null),
('TC-CIR-0001','Cirio Pascual cruz roja','Cirios y velas',null,8,'pieza',390,null,'fotos/TC-CIR-0001.webp',null),
('TC-CIR-0002','Cirio Pascual etiqueta dorada','Cirios y velas',null,7,'pieza',390,null,'fotos/TC-CIR-0002.webp',null),
('TC-CIR-0003','Cirio Pascual cruz roja','Cirios y velas',null,3,'pieza',260,null,'fotos/TC-CIR-0003.webp',null),
('TC-CIR-0004','Cirio Pascual etiqueta dorada','Cirios y velas',null,60,'pieza',70,null,'fotos/TC-CIR-0004.webp',null),
('TC-CIR-0005','Cirio Pascual cruz roja','Cirios y velas',null,24,'pieza',100,null,'fotos/TC-CIR-0005.webp',null),
('TC-CIR-0006','Cirio Pascual cruz roja','Cirios y velas',null,29,'pieza',75,null,'fotos/TC-CIR-0006.webp',null),
('TC-CIR-0007','Veladoras decoradas variadas','Cirios y velas',null,18,'pieza',50,null,'fotos/TC-CIR-0007.webp',null),
('TC-CIR-0008','Veladoras religiosas variadas','Cirios y velas',null,88,'pieza',40,null,'fotos/TC-CIR-0008.webp',null),
('TC-CIR-0009','Cirios religiosos decorados variados','Cirios y velas',null,33,'pieza',120,null,'fotos/TC-CIR-0009.webp',null)
on conflict (codigo) do update set
  producto = excluded.producto, categoria = excluded.categoria, altura_cm = excluded.altura_cm,
  existencia = excluded.existencia, unidad = excluded.unidad, precio = excluded.precio,
  precio_oferta = excluded.precio_oferta, foto = excluded.foto, notas = excluded.notas, actualizado = now();

select 'inventario listo' as resultado,
       (select count(*) from public.inventario) as articulos,
       (select count(*) from public.inventario where precio is not null) as con_precio,
       (select coalesce(sum(existencia * coalesce(precio_oferta, precio)), 0) from public.inventario) as importe_con_oferta,
       (select count(*) from public.ventas) as ventas_intactas;
