-- ============================================================
-- Sustituye la rutina activa de Pablo Lorenzo (m2p8ec) por una nueva
-- de 3 días (Pierna / Espalda / Pecho), con la anotación general de
-- cadencia y RIR. La rutina anterior se desactiva (no se borra), para
-- conservar su historial de sesiones.
-- ============================================================

with cliente as (
  select id from clientes where codigo = 'm2p8ec'
), desactivar as (
  update rutinas set activa = false
  where cliente_id = (select id from cliente) and activa = true
  returning id
), nueva_rutina as (
  insert into rutinas (cliente_id, nombre, notas)
  select id, 'Pierna / Espalda / Pecho', 'Cadencia 2-1-3-1. Entrenamiento a RIR 1-2.' from cliente
  returning id
), dia1 as (
  insert into dias (rutina_id, nombre, orden)
  select id, 'Día 1 - Pierna', 1 from nueva_rutina
  returning id
), dia2 as (
  insert into dias (rutina_id, nombre, orden)
  select id, 'Día 2 - Espalda', 2 from nueva_rutina
  returning id
), dia3 as (
  insert into dias (rutina_id, nombre, orden)
  select id, 'Día 3 - Pecho', 3 from nueva_rutina
  returning id
), ej_dia1 as (
  insert into ejercicios (dia_id, nombre, series, reps_objetivo, notas, orden)
  select dia1.id, v.nombre, v.series, v.reps, v.notas, v.orden
  from dia1, (values
    ('Femoral sentado', 3, '12-15', null::text, 1),
    ('Femoral tumbado', 3, '8-10', null::text, 2),
    ('Extensiones unilaterales', 3, '8-10', null::text, 3),
    ('Belt squat', 3, '8-10', null::text, 4),
    ('Prensa inclinada', 3, '8-10', null::text, 5),
    ('Aductor', 3, '8-10', null::text, 6),
    ('Abductor', 3, '10', null::text, 7)
  ) as v(nombre, series, reps, notas, orden)
  returning id
), ej_dia2 as (
  insert into ejercicios (dia_id, nombre, series, reps_objetivo, notas, orden)
  select dia2.id, v.nombre, v.series, v.reps, v.notas, v.orden
  from dia2, (values
    ('Jalón neutro', 3, '10', null::text, 1),
    ('Remo en punta', 3, '10', null::text, 2),
    ('Jalón discos unilateral', 3, '10', null::text, 3),
    ('Remo con mancuerna', 3, '10', null::text, 4),
    ('Peso muerto', 2, '8', null::text, 5),
    ('Curl barra Z', 5, '10', null::text, 6)
  ) as v(nombre, series, reps, notas, orden)
  returning id
), ej_dia3 as (
  insert into ejercicios (dia_id, nombre, series, reps_objetivo, notas, orden)
  select dia3.id, v.nombre, v.series, v.reps, v.notas, v.orden
  from dia3, (values
    ('Press máquina convergente', 3, '8', null::text, 1),
    ('Aperturas inclinadas discos', 3, '8-10', null::text, 2),
    ('Press mancuerna inclinado', 3, '8-10', null::text, 3),
    ('Fondos lastrados', 2, 'al fallo', null::text, 4),
    ('Elevaciones laterales mancuerna', 3, '12', null::text, 5),
    ('Elevaciones laterales cable', 3, '12', null::text, 6),
    ('Press francés', 5, '12-15', null::text, 7)
  ) as v(nombre, series, reps, notas, orden)
  returning id
)
select 'rutina pablo pierna/espalda/pecho creada' as status;
