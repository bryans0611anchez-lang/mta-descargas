-- ============================================================================
-- SISTEMA DE COMUNITARIAS - ARCHIVO DE CONFIGURACIÓN
-- ============================================================================
CONFIG = {}

-- ----------------------------------------------------------------------------
-- 1. INFORMACIÓN Y ESTILO
-- ----------------------------------------------------------------------------
CONFIG.ServerName = "MI SERVIDOR ROLEPLAY"
CONFIG.ChatPrefix = "#FF9F0A[Comunitarias] #FFFFFF"

-- ----------------------------------------------------------------------------
-- 2. DISCORD WEBHOOK LOGS
-- ----------------------------------------------------------------------------
CONFIG.DiscordWebhookEnabled = true
-- Coloca aquí tu enlace de Webhook de Discord:
CONFIG.DiscordWebhookURL = "https://discord.com/api/webhooks/1547637497444565043/Bulxy3i-8QigNOkMJN2rLMNYZP2pUgniCgoHcELCApLWmn4zekDUTKSuTNxxtuU9LKxg"

-- ----------------------------------------------------------------------------
-- 3. PERMISOS DE STAFF / ADMINISTRADORES
-- ----------------------------------------------------------------------------
-- Grupos de ACL con permiso para usar los comandos /sancion y /nosancion
CONFIG.AllowedACL = {
    "Admin",
    "SuperAdmin",
    "Staff",
    "Moderador",
    "Console"
}

-- ----------------------------------------------------------------------------
-- 4. COORDENADAS Y ENTORNOS
-- ----------------------------------------------------------------------------

-- A) Ubicación de Comunitarias / Cárcel
CONFIG.JailLocation = {
    x = 1585.279,
    y = 1162.246,
    z = 10.805,
    rot = 254.5,
    interior = 0,
    dimension = 5 -- Dimensión aislada para los sancionados
}

-- B) Ubicación de Liberación (Frente a Comisaría LSPD)
CONFIG.ReleaseLocation = {
    x = 1554.0,
    y = -1675.6,
    z = 16.1,
    rot = 90.0,
    interior = 0,
    dimension = 0
}

-- ----------------------------------------------------------------------------
-- 5. TRABAJOS Y RECOLECCIÓN DE CAJAS
-- ----------------------------------------------------------------------------
CONFIG.TaskDuration = 3000          -- Tiempo en milisegundos para recoger cada caja (3000 ms = 3 segundos)
CONFIG.BoxModel = 1271              -- ID del modelo del objeto (1271 = Caja de madera, 1220 = Caja de cartón)
CONFIG.MarkerSize = 1.5             -- Tamaño del marcador
CONFIG.MarkerColor = {255, 170, 0, 150} -- Color del marcador (R, G, B, A)

-- Puntos de aparición aleatorios para las cajas de comunitarias
CONFIG.TaskSpawners = {
    { x = 1557.634, y = 1160.603, z = 10.805 },
    { x = 1554.538, y = 1178.207, z = 10.813 },
    { x = 1572.505, y = 1193.194, z = 10.813 },
    { x = 1585.279, y = 1162.246, z = 10.805 },
    { x = 1565.400, y = 1170.800, z = 10.805 },
    { x = 1578.100, y = 1180.200, z = 10.805 },
    { x = 1560.800, y = 1185.500, z = 10.805 },
    { x = 1570.200, y = 1165.300, z = 10.805 },
    { x = 1580.600, y = 1175.400, z = 10.805 },
    { x = 1558.900, y = 1190.100, z = 10.805 },
    { x = 1568.300, y = 1182.000, z = 10.805 },
    { x = 1575.000, y = 1188.500, z = 10.805 },
    { x = 1562.100, y = 1168.200, z = 10.805 },
    { x = 1573.400, y = 1172.900, z = 10.805 },
    { x = 1567.800, y = 1187.600, z = 10.805 }
}
