-- Cambios pedidos por el responsable del sitio en «Cambios para pagina bko.docx» (11-12-2026).
-- 1) Nuevos clientes en el carrusel: SRP Solutions (con frase bajo el nombre, en js/clients-render.js clientTaglines), Liebherr y Mitta.
-- 2) CAUCE: nuevo título y presentación.
begin;

insert into public.bko_clients(slug,name,original_name,website_url,website_original,website_verified,logo_local_path,logo_storage_path,logo_verified,logo_authorized,logo_source,logo_source_original,logo_status_original,verification_status,observations,sector,sector_source,description,sort_order,active,published,featured,relation_authorized,authorization_reference,logo_authorization_reference,original_row,logo_width,logo_height,logo_background) values('srp-solutions','SRP Solutions','SRP Solutions','','',false,'assets/clientes/srp-solutions.jpg','',true,true,'Logotipo entregado por el responsable del sitio (clientes/srp solutions.jpeg)','clientes/srp solutions.jpeg','Logotipo entregado por el cliente','verified','Cliente agregado por instrucción del responsable del sitio (11-12-2026).','general','','Maquinaria, servicios y coordinación para proyectos mineros.',420,true,true,true,true,'Instrucción del responsable del sitio, 11-12-2026: agregar SRP Solutions al carrusel con su logotipo.','Instrucción del responsable del sitio, 11-12-2026, de mostrar el logotipo de SRP Solutions.','clientes/srp solutions.jpeg, nuevo cliente con su logo',433,200,'white') on conflict(slug) do nothing;

insert into public.bko_clients(slug,name,original_name,website_url,website_original,website_verified,logo_local_path,logo_storage_path,logo_verified,logo_authorized,logo_source,logo_source_original,logo_status_original,verification_status,observations,sector,sector_source,description,sort_order,active,published,featured,relation_authorized,authorization_reference,logo_authorization_reference,original_row,logo_width,logo_height,logo_background) values('liebherr','Liebherr','Liebherr','','',false,'assets/clientes/liebherr.jpg','',true,true,'Logotipo entregado por el responsable del sitio (clientes/liebherr.jpeg)','clientes/liebherr.jpeg','Logotipo entregado por el cliente','verified','Cliente agregado por instrucción del responsable del sitio (11-12-2026).','general','','Maquinaria y equipos.',430,true,true,true,true,'Instrucción del responsable del sitio, 11-12-2026: agregar Liebherr al carrusel con su logotipo.','Instrucción del responsable del sitio, 11-12-2026, de mostrar el logotipo de Liebherr.','clientes/liebherr.jpeg, nuevo cliente con su logo',632,220,'white') on conflict(slug) do nothing;

insert into public.bko_clients(slug,name,original_name,website_url,website_original,website_verified,logo_local_path,logo_storage_path,logo_verified,logo_authorized,logo_source,logo_source_original,logo_status_original,verification_status,observations,sector,sector_source,description,sort_order,active,published,featured,relation_authorized,authorization_reference,logo_authorization_reference,original_row,logo_width,logo_height,logo_background) values('mitta','Mitta','Mitta','https://mitta.cl/','https://mitta.cl/sucursales/taller-calama/',true,'assets/clientes/mitta.png','',true,true,'Logotipo del sitio oficial mitta.cl (clientes/mitta.webp)','https://mitta.cl/images/logo-mitta-negro.webp','Logotipo del sitio oficial','verified','Cliente agregado por instrucción del responsable del sitio (11-12-2026), sucursal Taller Calama.','general','https://mitta.cl/','Arriendo de vehículos y taller (sucursal Calama).',440,true,true,true,true,'Instrucción del responsable del sitio, 11-12-2026: agregar Mitta (mitta.cl, Taller Calama) al carrusel con su logotipo.','Instrucción del responsable del sitio, 11-12-2026, de mostrar el logotipo de Mitta.','mitta.cl, nuevo cliente con su logo',213,88,'white') on conflict(slug) do nothing;

-- El trigger bko_client_revision puede desmarcar la verificación del logotipo; se reconfirma.
update public.bko_clients set
  logo_verified = true, logo_authorized = true, verification_status = 'verified', published = true, active = true, featured = true,
  logo_authorization_reference = 'Instrucción del responsable del sitio, 11-12-2026, de mostrar el logotipo de ' || name || '.'
where slug in ('srp-solutions','liebherr','mitta');

-- CAUCE: título y presentación.
update public.bko_content set data = data
  || jsonb_build_object('title', 'GESTIÓN INTEGRAL EN COBRANZAS')
  || jsonb_build_object('intro', E'Estrategia, negociación y resultados.\nMás de US$ 1.200.000 en cartera gestionada.')
where id = 'cauce';

commit;
