-- Tabla principal de modelos
CREATE TABLE modelos (
    id_modelo INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    costo_china DECIMAL(10,2),
    precio_venta DECIMAL(10,2),
    stock_minimo INT
);

-- Tabla de pedidos basada en tu PDF
CREATE TABLE pedidos_surtido (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    folio_embarque VARCHAR(50),
    talla DECIMAL(3,1),
    cantidad INT,
    FOREIGN KEY (id_modelo) REFERENCES modelos(id_modelo)
);