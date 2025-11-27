-- ============================================
--   CREACIÓN DE TABLAS - TACOS "EL CHAVO"
-- ============================================

-- Tabla: Cliente
CREATE TABLE IF NOT EXISTS Cliente (
    ID_Cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Telefono TEXT,
    Correo TEXT,
    Direccion TEXT
);

-- Tabla: Producto (Tacos, bebidas, extras)
CREATE TABLE IF NOT EXISTS Producto (
    ID_Producto INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Tipo TEXT NOT NULL,               -- taco, bebida, extra
    Precio REAL NOT NULL,
    Disponibilidad INTEGER NOT NULL   -- 1 disponible, 0 no
);

-- Tabla: Pedido
CREATE TABLE IF NOT EXISTS Pedido (
    ID_Pedido INTEGER PRIMARY KEY AUTOINCREMENT,
    Fecha TEXT NOT NULL,
    Hora TEXT NOT NULL,
    Total REAL NOT NULL,
    Metodo_Pago TEXT NOT NULL,
    ID_Cliente INTEGER,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente)
);

-- Tabla: Inventario
CREATE TABLE IF NOT EXISTS Inventario (
    ID_Inventario INTEGER PRIMARY KEY AUTOINCREMENT,
    ID_Producto INTEGER NOT NULL,
    Cantidad_Disponible REAL NOT NULL,
    Unidad_Medida TEXT NOT NULL,       -- piezas, litros, kilos
    Ultima_Actualizacion TEXT NOT NULL,
    FOREIGN KEY (ID_Producto) REFERENCES Producto(ID_Producto)
);

-- Tabla: Empleado
CREATE TABLE IF NOT EXISTS Empleado (
    ID_Empleado INTEGER PRIMARY KEY AUTOINCREMENT,
    Nombre TEXT NOT NULL,
    Puesto TEXT NOT NULL,              -- taquero, auxiliar, cajero
    Turno TEXT NOT NULL,               -- matutino, vespertino, nocturno
    Telefono TEXT
);

-- Tabla: Evento (servicios para reuniones)
CREATE TABLE IF NOT EXISTS Evento (
    ID_Evento INTEGER PRIMARY KEY AUTOINCREMENT,
    ID_Cliente INTEGER NOT NULL,
    Fecha TEXT NOT NULL,
    Tipo_Evento TEXT NOT NULL,         -- taquiza, reunión, evento familiar
    Cantidad_Invitados INTEGER NOT NULL,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente)
);

-- ============================================
--  VERIFICACIÓN DE TABLAS
-- ============================================

SELECT name FROM sqlite_master WHERE type = 'table';

PRAGMA table_info(Cliente);
PRAGMA table_info(Producto);
PRAGMA table_info(Pedido);
PRAGMA table_info(Inventario);
PRAGMA table_info(Empleado);
PRAGMA table_info(Evento);

-- ============================================
--  INSERCIONES DE PRUEBA (Tacos "El Chavo")
-- ============================================

-- Clientes
INSERT INTO Cliente (Nombre, Telefono, Correo, Direccion)
VALUES ('Luis “El Güero” López', '6681234567', 'guero@gmail.com', 'Col. Jiquilpan, Los Mochis');

-- Productos típicos del negocio
INSERT INTO Producto (Nombre, Tipo, Precio, Disponibilidad)
VALUES 
('Taco de Chilorio', 'taco', 15, 1),
('Taco de Papa', 'taco', 12, 1),
('Taco de Frijol', 'taco', 12, 1),
('Refresco Coca-Cola', 'bebida', 20, 1),
('Agua de Horchata', 'bebida', 18, 1);

-- Inventario inicial
INSERT INTO Inventario (ID_Producto, Cantidad_Disponible, Unidad_Medida, Ultima_Actualizacion)
VALUES 
(1, 200, 'piezas', DATE('now')),
(2, 150, 'piezas', DATE('now')),
(3, 150, 'piezas', DATE('now')),
(4, 40, 'piezas', DATE('now')),
(5, 25, 'litros', DATE('now'));

-- Empleados reales del giro
INSERT INTO Empleado (Nombre, Puesto, Turno, Telefono)
VALUES 
('Carlos “El Chavo” Hernández', 'Taquero', 'Matutino', '6689876543'),
('María Torres', 'Cajera', 'Vespertino', '6687654321');

-- Eventos a domicilio
INSERT INTO Evento (ID_Cliente, Fecha, Tipo_Evento, Cantidad_Invitados)
VALUES 
(1, '2025-12-15', 'Taquiza Familiar', 50);

-- Pedido de ejemplo
INSERT INTO Pedido (Fecha, Hora, Total, Metodo_Pago, ID_Cliente)
VALUES (DATE('now'), TIME('now'), 180, 'Efectivo', 1);

-- Verificación
SELECT * FROM Cliente;
SELECT * FROM Producto;
SELECT * FROM Inventario;
SELECT * FROM Empleado;
SELECT * FROM Evento;
SELECT * FROM Pedido;
