-- LBWUS | Anexo A del informe del modelo de datos

-- Tablas y columnas del dominio LBWUS
SELECT table_name, ordinal_position, column_name,
       data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name ~ (
      '^(alumnos|agenda|apoderados|mensajes|notificaciones|'
      || 'observaciones|resenas|soporte|requerimientos|'
      || 'supresiones|admin_portal)_')
ORDER BY table_name, ordinal_position;

-- Restricciones de claves, unicidad y comprobación
SELECT conrelid::regclass AS tabla, conname,
       contype, pg_get_constraintdef(oid) AS definicion
FROM pg_constraint
WHERE connamespace = 'public'::regnamespace
ORDER BY conrelid::regclass::text, conname;

-- Índices y condiciones de unicidad parcial
SELECT tablename, indexname, indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;

-- Registro de migraciones aplicadas
SELECT app, name, applied
FROM django_migrations
ORDER BY app, name;
