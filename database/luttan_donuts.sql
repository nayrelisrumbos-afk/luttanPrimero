-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema luttan_donuts
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema luttan_donuts
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `luttan_donuts` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `luttan_donuts` ;

-- -----------------------------------------------------
-- Table `luttan_donuts`.`rol`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`rol` (
  `idRol` INT NOT NULL AUTO_INCREMENT,
  `nombre_rol` VARCHAR(50) NOT NULL,
  `descripcion` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`idRol`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`usuario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`usuario` (
  `idUsuario` INT NOT NULL AUTO_INCREMENT,
  `usuario` VARCHAR(30) NOT NULL,
  `contraseña` VARCHAR(255) NOT NULL,
  `nombre` VARCHAR(50) NOT NULL,
  `apellido` VARCHAR(50) NOT NULL,
  `estado` ENUM('Activo', 'Inactivo') NOT NULL,
  `idRol` INT NOT NULL,
  PRIMARY KEY (`idUsuario`, `idRol`),
  UNIQUE INDEX `usuario` (`usuario` ASC) VISIBLE,
  INDEX `fk_usuario_rol1_idx` (`idRol` ASC) VISIBLE,
  CONSTRAINT `fk_usuario_rol1`
    FOREIGN KEY (`idRol`)
    REFERENCES `luttan_donuts`.`rol` (`idRol`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`caja`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`caja` (
  `idCaja` INT NOT NULL AUTO_INCREMENT,
  `fecha` DATE NOT NULL,
  `dinero_base` DECIMAL(10,2) NOT NULL,
  `total_ingresos` DECIMAL(10,2) NOT NULL,
  `total_egresos` DECIMAL(10,2) NOT NULL,
  `total_final` DECIMAL(10,2) NOT NULL,
  `idUsuario` INT NOT NULL,
  PRIMARY KEY (`idCaja`, `idUsuario`),
  INDEX `fk_Caja_Usuario1_idx` (`idUsuario` ASC) VISIBLE,
  CONSTRAINT `fk_Caja_Usuario1`
    FOREIGN KEY (`idUsuario`)
    REFERENCES `luttan_donuts`.`usuario` (`idUsuario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`cliente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`cliente` (
  `idCliente` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(80) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `direccion` VARCHAR(150) NULL DEFAULT NULL,
  `tipo_cliente` ENUM('Normal', 'Corporativo') NOT NULL,
  `puntos_fidelidad` INT NOT NULL DEFAULT '0',
  PRIMARY KEY (`idCliente`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`proveedor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`proveedor` (
  `idProveedor` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `direccion` VARCHAR(150) NULL DEFAULT NULL,
  PRIMARY KEY (`idProveedor`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`compra`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`compra` (
  `idCompra` INT NOT NULL AUTO_INCREMENT,
  `fecha` DATE NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `idProveedor` INT NOT NULL,
  PRIMARY KEY (`idCompra`, `idProveedor`),
  INDEX `fk_Compra_Proveedor1_idx` (`idProveedor` ASC) VISIBLE,
  CONSTRAINT `fk_Compra_Proveedor1`
    FOREIGN KEY (`idProveedor`)
    REFERENCES `luttan_donuts`.`proveedor` (`idProveedor`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`materiaprima`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`materiaprima` (
  `idMateriaPrima` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `unidad_medida` VARCHAR(20) NOT NULL,
  `stock` DECIMAL(10,2) NOT NULL,
  `stock_minimo` DECIMAL(10,2) NOT NULL,
  `fecha_vencimiento` DATE NOT NULL,
  PRIMARY KEY (`idMateriaPrima`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`detallecompra`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`detallecompra` (
  `idDetalleCompra` INT NOT NULL AUTO_INCREMENT,
  `cantidad` DECIMAL(10,2) NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  `idMateriaPrima` INT NOT NULL,
  `idCompra` INT NOT NULL,
  PRIMARY KEY (`idDetalleCompra`, `idMateriaPrima`, `idCompra`),
  INDEX `fk_DetalleCompra_MateriaPrima1_idx` (`idMateriaPrima` ASC) VISIBLE,
  INDEX `fk_DetalleCompra_compra1_idx` (`idCompra` ASC) VISIBLE,
  CONSTRAINT `fk_DetalleCompra_compra1`
    FOREIGN KEY (`idCompra`)
    REFERENCES `luttan_donuts`.`compra` (`idCompra`),
  CONSTRAINT `fk_DetalleCompra_MateriaPrima1`
    FOREIGN KEY (`idMateriaPrima`)
    REFERENCES `luttan_donuts`.`materiaprima` (`idMateriaPrima`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`mesa`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`mesa` (
  `idMesa` INT NOT NULL AUTO_INCREMENT,
  `numero` INT NOT NULL,
  `capacidad` INT NOT NULL,
  `estado` ENUM('Libre', 'Ocupada', 'Reservada') NOT NULL,
  PRIMARY KEY (`idMesa`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`pedido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`pedido` (
  `idPedido` INT NOT NULL AUTO_INCREMENT,
  `fecha` DATETIME NOT NULL,
  `tipo_pedido` ENUM('Mesa', 'Llevar', 'Domicilio') NOT NULL,
  `estado` ENUM('Pendiente', 'Preparando', 'Entregado', 'Cancelado') NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `idUsuario` INT NOT NULL,
  `idCliente` INT NOT NULL,
  `idMesa` INT NOT NULL,
  PRIMARY KEY (`idPedido`, `idUsuario`, `idCliente`, `idMesa`),
  INDEX `fk_pedido_usuario1_idx` (`idUsuario` ASC) VISIBLE,
  INDEX `fk_Pedido_Cliente1_idx` (`idCliente` ASC) VISIBLE,
  INDEX `fk_Pedido_Mesa1_idx` (`idMesa` ASC) VISIBLE,
  CONSTRAINT `fk_Pedido_Cliente1`
    FOREIGN KEY (`idCliente`)
    REFERENCES `luttan_donuts`.`cliente` (`idCliente`),
  CONSTRAINT `fk_Pedido_Mesa1`
    FOREIGN KEY (`idMesa`)
    REFERENCES `luttan_donuts`.`mesa` (`idMesa`),
  CONSTRAINT `fk_pedido_usuario1`
    FOREIGN KEY (`idUsuario`)
    REFERENCES `luttan_donuts`.`usuario` (`idUsuario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`producto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`producto` (
  `idProducto` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` VARCHAR(255) NULL DEFAULT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  `precio_caja` DECIMAL(10,2) NULL DEFAULT NULL,
  `stock` INT NOT NULL,
  `stock_minimo` INT NOT NULL,
  `estado` ENUM('Disponible', 'Agotado', 'Inactivo') NOT NULL,
  PRIMARY KEY (`idProducto`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`detallepedido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`detallepedido` (
  `idDetallePedido` INT NOT NULL AUTO_INCREMENT,
  `cantidad` INT NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  `idPedido` INT NOT NULL,
  `Producto_idProducto` INT NOT NULL,
  PRIMARY KEY (`idDetallePedido`, `idPedido`, `Producto_idProducto`),
  INDEX `fk_DetallePedido_Pedido1_idx` (`idPedido` ASC) VISIBLE,
  INDEX `fk_DetallePedido_Producto1_idx` (`Producto_idProducto` ASC) VISIBLE,
  CONSTRAINT `fk_DetallePedido_Pedido1`
    FOREIGN KEY (`idPedido`)
    REFERENCES `luttan_donuts`.`pedido` (`idPedido`),
  CONSTRAINT `fk_DetallePedido_Producto1`
    FOREIGN KEY (`Producto_idProducto`)
    REFERENCES `luttan_donuts`.`producto` (`idProducto`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`domicilio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`domicilio` (
  `idDomicilio` INT NOT NULL AUTO_INCREMENT,
  `direccion` VARCHAR(150) NOT NULL,
  `telefono` VARCHAR(15) NOT NULL,
  `fecha_entrega` DATETIME NOT NULL,
  `costo_envio` DECIMAL(10,2) NOT NULL,
  `estado` ENUM('Pendiente', 'En camino', 'Entregado') NOT NULL,
  `idPedido` INT NOT NULL,
  PRIMARY KEY (`idDomicilio`, `idPedido`),
  INDEX `fk_Domicilio_Pedido1_idx` (`idPedido` ASC) VISIBLE,
  CONSTRAINT `fk_Domicilio_Pedido1`
    FOREIGN KEY (`idPedido`)
    REFERENCES `luttan_donuts`.`pedido` (`idPedido`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`gasto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`gasto` (
  `idGasto` INT NOT NULL AUTO_INCREMENT,
  `descripcion` VARCHAR(200) NOT NULL,
  `valor` DECIMAL(10,2) NOT NULL,
  `fecha` DATE NOT NULL,
  `tipo` VARCHAR(50) NOT NULL,
  `idDetalleCompra` INT NOT NULL,
  `idUsuario` INT NOT NULL,
  PRIMARY KEY (`idGasto`, `idDetalleCompra`, `idUsuario`),
  INDEX `fk_gasto_detalle_compra1_idx` (`idDetalleCompra` ASC) VISIBLE,
  INDEX `fk_gasto_Usuario1_idx` (`idUsuario` ASC) VISIBLE,
  CONSTRAINT `fk_gasto_detalle_compra1`
    FOREIGN KEY (`idDetalleCompra`)
    REFERENCES `luttan_donuts`.`detallecompra` (`idDetalleCompra`),
  CONSTRAINT `fk_gasto_Usuario1`
    FOREIGN KEY (`idUsuario`)
    REFERENCES `luttan_donuts`.`usuario` (`idUsuario`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`pago`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`pago` (
  `idPago` INT NOT NULL AUTO_INCREMENT,
  `metodo_pago` ENUM('Efectivo', 'Tarjeta', 'QR') NOT NULL,
  `valor_pagado` DECIMAL(10,2) NOT NULL,
  `cambio` DECIMAL(10,2) NULL DEFAULT '0.00',
  `fecha_pago` DATETIME NOT NULL,
  `idPedido` INT NOT NULL,
  PRIMARY KEY (`idPago`, `idPedido`),
  INDEX `fk_Pago_Pedido1_idx` (`idPedido` ASC) VISIBLE,
  CONSTRAINT `fk_Pago_Pedido1`
    FOREIGN KEY (`idPedido`)
    REFERENCES `luttan_donuts`.`pedido` (`idPedido`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`promocion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`promocion` (
  `id_promocion` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` TEXT NULL DEFAULT NULL,
  `descuento` DECIMAL(5,2) NOT NULL,
  `fecha_inicio` DATE NOT NULL,
  `fecha_fin` DATE NOT NULL,
  `estado` ENUM('Activa', 'Inactiva') NOT NULL,
  PRIMARY KEY (`id_promocion`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `luttan_donuts`.`producto_promocion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `luttan_donuts`.`producto_promocion` (
  `id_producto` INT NOT NULL,
  `id_promocion` INT NOT NULL,
  PRIMARY KEY (`id_producto`, `id_promocion`),
  INDEX `id_promocion` (`id_promocion` ASC) VISIBLE,
  CONSTRAINT `producto_promocion_ibfk_1`
    FOREIGN KEY (`id_producto`)
    REFERENCES `luttan_donuts`.`producto` (`idProducto`),
  CONSTRAINT `producto_promocion_ibfk_2`
    FOREIGN KEY (`id_promocion`)
    REFERENCES `luttan_donuts`.`promocion` (`id_promocion`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
