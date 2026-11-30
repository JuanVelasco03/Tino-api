-- Permisos de tabla explícitos para `authenticated`.
--
-- Las migraciones anteriores dependían de los privilegios por defecto que
-- Supabase daba a anon/authenticated en `public`. Un proyecto creado sin
-- «exponer tablas automáticamente» no los tiene, y la API falla con
-- «permission denied for table …» aunque las políticas RLS estén bien.
--
-- Aquí se dan a `authenticated` los mismos privilegios efectivos que ya tenía
-- Tino dev (en dev esta migración no cambia nada). `anon` no recibe nada: la
-- API siempre consulta con el token del usuario (RN-19). El aislamiento entre
-- usuarios sigue a cargo de las políticas RLS (RN-12); esto solo abre la puerta
-- de la tabla, no las filas.

-- Tablas con lectura y escritura completas.
grant select, insert, update, delete on
  public.avisos_config,
  public.avisos_leidos,
  public.categorias,
  public.cuentas,
  public.cuentas_cambios,
  public.inversion_operaciones_cambios,
  public.metas,
  public.metas_cambios,
  public.metas_movimientos,
  public.movimiento_partes,
  public.movimientos,
  public.movimientos_cambios,
  public.perfiles,
  public.prestamos_cambios,
  public.prestamos_intereses,
  public.recurrentes,
  public.recurrentes_cambios,
  public.recurrentes_cierres,
  public.reglas_categoria,
  public.tarjetas,
  public.tarjetas_cambios,
  public.trm
to authenticated;

-- Tablas cuyo UPDATE es solo por columnas (ya concedido en su migración:
-- prestamos, inversiones, precios_automaticos). Aquí no se da UPDATE de tabla.
grant select, insert, delete on
  public.inversion_activos,
  public.inversion_operaciones,
  public.inversion_precios,
  public.prestamos
to authenticated;

-- Vistas de lectura.
grant select on
  public.movimientos_detalle,
  public.prestamos_detalle,
  public.recurrentes_detalle
to authenticated;

-- Funciones que en dev se ejecutaban por el permiso por defecto de PUBLIC.
grant execute on function public.naturaleza_de to authenticated;
