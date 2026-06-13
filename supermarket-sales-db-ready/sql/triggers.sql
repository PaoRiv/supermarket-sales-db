USE supermarket_sales_db;

DROP TRIGGER IF EXISTS before_factura_insert;
DROP TRIGGER IF EXISTS before_factura_update;
DROP TRIGGER IF EXISTS before_detalle_factura_insert;
DROP TRIGGER IF EXISTS before_detalle_factura_update;

DELIMITER $$

CREATE TRIGGER before_factura_insert
BEFORE INSERT ON factura
FOR EACH ROW
BEGIN
    IF NEW.rating < 1 OR NEW.rating > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el rating debe estar entre 1 y 10.';
    END IF;

    IF NEW.total < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el total de la factura no puede ser negativo.';
    END IF;

    IF NEW.impuesto < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el impuesto no puede ser negativo.';
    END IF;
END$$

CREATE TRIGGER before_factura_update
BEFORE UPDATE ON factura
FOR EACH ROW
BEGIN
    IF NEW.rating < 1 OR NEW.rating > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el rating debe estar entre 1 y 10.';
    END IF;

    IF NEW.total < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el total de la factura no puede ser negativo.';
    END IF;

    IF NEW.impuesto < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el impuesto no puede ser negativo.';
    END IF;
END$$

CREATE TRIGGER before_detalle_factura_insert
BEFORE INSERT ON detalle_factura
FOR EACH ROW
BEGIN
    IF NEW.cantidad <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: la cantidad debe ser mayor que 0.';
    END IF;

    IF NEW.precio_unitario <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el precio unitario debe ser mayor que 0.';
    END IF;

    SET NEW.subtotal_linea = NEW.cantidad * NEW.precio_unitario;
    SET NEW.impuesto_linea = NEW.subtotal_linea * 0.05;
    SET NEW.total_linea = NEW.subtotal_linea + NEW.impuesto_linea;
END$$

CREATE TRIGGER before_detalle_factura_update
BEFORE UPDATE ON detalle_factura
FOR EACH ROW
BEGIN
    IF NEW.cantidad <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: la cantidad debe ser mayor que 0.';
    END IF;

    IF NEW.precio_unitario <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: el precio unitario debe ser mayor que 0.';
    END IF;

    SET NEW.subtotal_linea = NEW.cantidad * NEW.precio_unitario;
    SET NEW.impuesto_linea = NEW.subtotal_linea * 0.05;
    SET NEW.total_linea = NEW.subtotal_linea + NEW.impuesto_linea;
END$$

DELIMITER ;
