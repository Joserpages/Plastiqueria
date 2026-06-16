-- Actualización mínima para los requerimientos solicitados.
-- Base de datos: MySQL
-- IMPORTANTE: Este script NO usa migraciones de Laravel.
-- Ejecutar dentro de la base de datos actual del sistema.

SET @db := DATABASE();

-- =============================
-- Pedidos de ruta: monto variable
-- =============================
SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE pedidos ADD COLUMN monto_variable_estado VARCHAR(30) NULL',
    'SELECT ''pedidos.monto_variable_estado ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'pedidos' AND COLUMN_NAME = 'monto_variable_estado'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE pedidos ADD COLUMN monto_variable_aprobado_por BIGINT UNSIGNED NULL',
    'SELECT ''pedidos.monto_variable_aprobado_por ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'pedidos' AND COLUMN_NAME = 'monto_variable_aprobado_por'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE pedidos ADD COLUMN monto_variable_aprobado_en DATETIME NULL',
    'SELECT ''pedidos.monto_variable_aprobado_en ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'pedidos' AND COLUMN_NAME = 'monto_variable_aprobado_en'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE pedido_detalles ADD COLUMN es_monto_variable TINYINT(1) NOT NULL DEFAULT 0',
    'SELECT ''pedido_detalles.es_monto_variable ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'pedido_detalles' AND COLUMN_NAME = 'es_monto_variable'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'CREATE INDEX idx_pedido_detalles_monto_variable ON pedido_detalles (pedido_id, es_monto_variable)',
    'SELECT ''idx_pedido_detalles_monto_variable ya existe'''
  )
  FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'pedido_detalles' AND INDEX_NAME = 'idx_pedido_detalles_monto_variable'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- =============================
-- Ventas de tienda: monto variable
-- =============================
SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE ventas_tienda ADD COLUMN monto_variable_estado VARCHAR(30) NULL',
    'SELECT ''ventas_tienda.monto_variable_estado ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'ventas_tienda' AND COLUMN_NAME = 'monto_variable_estado'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE ventas_tienda ADD COLUMN monto_variable_aprobado_por BIGINT UNSIGNED NULL',
    'SELECT ''ventas_tienda.monto_variable_aprobado_por ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'ventas_tienda' AND COLUMN_NAME = 'monto_variable_aprobado_por'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE ventas_tienda ADD COLUMN monto_variable_aprobado_en DATETIME NULL',
    'SELECT ''ventas_tienda.monto_variable_aprobado_en ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'ventas_tienda' AND COLUMN_NAME = 'monto_variable_aprobado_en'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'ALTER TABLE venta_tienda_detalles ADD COLUMN es_monto_variable TINYINT(1) NOT NULL DEFAULT 0',
    'SELECT ''venta_tienda_detalles.es_monto_variable ya existe'''
  )
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'venta_tienda_detalles' AND COLUMN_NAME = 'es_monto_variable'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'CREATE INDEX idx_venta_tienda_detalles_monto_variable ON venta_tienda_detalles (venta_id, es_monto_variable)',
    'SELECT ''idx_venta_tienda_detalles_monto_variable ya existe'''
  )
  FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'venta_tienda_detalles' AND INDEX_NAME = 'idx_venta_tienda_detalles_monto_variable'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- =============================
-- Deudas / créditos: índice para aislamiento por tienda
-- =============================
SET @sql := (
  SELECT IF(COUNT(*) = 0,
    'CREATE INDEX idx_cuotas_ubicacion_estado ON cuotas (ubicacion_id, estado)',
    'SELECT ''idx_cuotas_ubicacion_estado ya existe'''
  )
  FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'cuotas' AND INDEX_NAME = 'idx_cuotas_ubicacion_estado'
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- Nota:
-- Las nuevas presentaciones "Medio Fardo" y "Ciento" se manejan desde producto_precios.presentacion.
-- No se insertan registros globales porque el sistema usa presentaciones por producto.
