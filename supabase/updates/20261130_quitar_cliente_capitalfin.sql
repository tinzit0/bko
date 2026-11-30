-- Se quita Capitalfin del carrusel de clientes por instrucción del responsable del sitio (30-11-2026).
-- La fila se conserva oculta (published/active = false) para poder restaurarla si hace falta.
begin;

update public.bko_clients set published = false, active = false, featured = false
where slug = 'capitalfin';

commit;
