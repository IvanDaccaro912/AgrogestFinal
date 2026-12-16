-- CreateEnum
CREATE TYPE "InvTipo" AS ENUM ('ALTA', 'USO', 'AJUSTE', 'BAJA');

-- CreateEnum
CREATE TYPE "ActTiempo" AS ENUM ('HORA', 'DIA');

-- CreateEnum
CREATE TYPE "MqEstado" AS ENUM ('OPERATIVA', 'EN_MANTENIMIENTO', 'FUERA_DE_SERVICIO');

-- CreateEnum
CREATE TYPE "MovCosechaTipo" AS ENUM ('ENTRADA', 'SALIDA', 'AJUSTE');

-- CreateEnum
CREATE TYPE "DestinoCosecha" AS ENUM ('SILO', 'VENTA_INMEDIATA');

-- CreateTable
CREATE TABLE "Campo" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "ubicacion" TEXT,
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Campo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Lote" (
    "id" TEXT NOT NULL,
    "campoId" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "superficieHa" DECIMAL(18,4) NOT NULL,
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Lote_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CultivoPlan" (
    "id" TEXT NOT NULL,
    "loteId" TEXT NOT NULL,
    "campania" TEXT NOT NULL,
    "cultivo" TEXT NOT NULL,
    "fechaSiembra" TIMESTAMP(3),
    "fechaCosechaEstimada" TIMESTAMP(3),
    "estado" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "CultivoPlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UnidadMedida" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,
    "descripcion" TEXT,

    CONSTRAINT "UnidadMedida_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CategoriaProducto" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "tipo" TEXT NOT NULL,

    CONSTRAINT "CategoriaProducto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Producto" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "categoriaId" TEXT NOT NULL,
    "unidadBaseId" TEXT NOT NULL,
    "esInsumo" BOOLEAN NOT NULL DEFAULT true,
    "esCosecha" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Producto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Deposito" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "ubicacion" TEXT,

    CONSTRAINT "Deposito_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "InventarioInsumo" (
    "id" TEXT NOT NULL,
    "productoId" TEXT NOT NULL,
    "depositoId" TEXT,
    "stock" DECIMAL(18,4) NOT NULL,
    "minStock" DECIMAL(18,4),
    "vencimiento" TIMESTAMP(3),
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "InventarioInsumo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MovimientoInventario" (
    "id" TEXT NOT NULL,
    "fecha" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tipo" "InvTipo" NOT NULL,
    "productoId" TEXT NOT NULL,
    "cantidad" DECIMAL(18,4) NOT NULL,
    "unidadId" TEXT NOT NULL,
    "costoUnitario" DECIMAL(18,2),
    "actividadId" TEXT,
    "compraItemId" TEXT,
    "notas" TEXT,

    CONSTRAINT "MovimientoInventario_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TipoActividad" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,
    "descripcion" TEXT,

    CONSTRAINT "TipoActividad_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EstadoActividad" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,

    CONSTRAINT "EstadoActividad_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Calidad" (
    "id" TEXT NOT NULL,
    "cultivo" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,
    "descripcion" TEXT,

    CONSTRAINT "Calidad_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Actividad" (
    "id" TEXT NOT NULL,
    "loteId" TEXT NOT NULL,
    "cultivoPlanId" TEXT,
    "tipoId" TEXT NOT NULL,
    "estadoId" TEXT NOT NULL,
    "fechaInicio" TIMESTAMP(3) NOT NULL,
    "fechaFin" TIMESTAMP(3),
    "unidadTiempo" "ActTiempo" NOT NULL,
    "notas" TEXT,
    "calidadId" TEXT,
    "unidadMedidaId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Actividad_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActividadProducto" (
    "id" TEXT NOT NULL,
    "actividadId" TEXT NOT NULL,
    "productoId" TEXT NOT NULL,
    "cantidad" DECIMAL(18,4) NOT NULL,
    "unidadId" TEXT NOT NULL,
    "costoUnitario" DECIMAL(18,2) NOT NULL,

    CONSTRAINT "ActividadProducto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActividadManoObra" (
    "id" TEXT NOT NULL,
    "actividadId" TEXT NOT NULL,
    "persona" TEXT NOT NULL,
    "rol" TEXT,
    "horas" DECIMAL(18,4) NOT NULL,
    "tarifaHora" DECIMAL(18,2) NOT NULL,

    CONSTRAINT "ActividadManoObra_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Maquinaria" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "categoria" TEXT,
    "estado" "MqEstado" NOT NULL DEFAULT 'OPERATIVA',
    "horasUsoAcumuladas" DECIMAL(18,4) NOT NULL DEFAULT 0,
    "periodicidadMantenimientoHoras" DECIMAL(18,4),
    "fechaAlta" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "usada" BOOLEAN NOT NULL DEFAULT false,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Maquinaria_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TipoMantenimiento" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,

    CONSTRAINT "TipoMantenimiento_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Mantenimiento" (
    "id" TEXT NOT NULL,
    "maquinariaId" TEXT NOT NULL,
    "tipoId" TEXT NOT NULL,
    "programadoPara" TIMESTAMP(3),
    "ejecutadoEn" TIMESTAMP(3),
    "alertaPreviaHoras" DECIMAL(18,4),
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Mantenimiento_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UsoMaquinaria" (
    "id" TEXT NOT NULL,
    "actividadId" TEXT NOT NULL,
    "maquinariaId" TEXT NOT NULL,
    "inicio" TIMESTAMP(3),
    "fin" TIMESTAMP(3),
    "horas" DECIMAL(18,4) NOT NULL,
    "observacion" TEXT,

    CONSTRAINT "UsoMaquinaria_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Silo" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "ubicacion" TEXT,
    "capacidadTn" DECIMAL(18,4) NOT NULL,
    "humedadPromedio" DECIMAL(18,4),
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Silo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UbicacionSilo" (
    "id" TEXT NOT NULL,
    "siloId" TEXT NOT NULL,
    "celda" TEXT,
    "nivel" TEXT,
    "capacidadTn" DECIMAL(18,4),

    CONSTRAINT "UbicacionSilo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StockCosecha" (
    "id" TEXT NOT NULL,
    "productoId" TEXT NOT NULL,
    "ubicacionSiloId" TEXT NOT NULL,
    "calidadId" TEXT NOT NULL,
    "humedad" DECIMAL(18,4) NOT NULL,
    "cantidadTn" DECIMAL(18,4) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "StockCosecha_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MovimientoCosecha" (
    "id" TEXT NOT NULL,
    "fecha" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tipo" "MovCosechaTipo" NOT NULL,
    "productoId" TEXT NOT NULL,
    "calidadId" TEXT NOT NULL,
    "humedad" DECIMAL(18,4) NOT NULL,
    "cantidadTn" DECIMAL(18,4) NOT NULL,
    "ubicacionSiloId" TEXT,
    "cosechaId" TEXT,
    "ventaItemId" TEXT,
    "notas" TEXT,

    CONSTRAINT "MovimientoCosecha_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Cosecha" (
    "id" TEXT NOT NULL,
    "loteId" TEXT NOT NULL,
    "cultivoPlanId" TEXT,
    "fecha" TIMESTAMP(3) NOT NULL,
    "rendimientoTn" DECIMAL(18,4) NOT NULL,
    "humedad" DECIMAL(18,4) NOT NULL,
    "calidadId" TEXT NOT NULL,
    "destino" "DestinoCosecha" NOT NULL,
    "ubicacionSiloId" TEXT,
    "notas" TEXT,

    CONSTRAINT "Cosecha_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CategoriaProveedor" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,

    CONSTRAINT "CategoriaProveedor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Proveedor" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "cuit" TEXT,
    "categoriaId" TEXT NOT NULL,
    "contacto" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Proveedor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Compra" (
    "id" TEXT NOT NULL,
    "proveedorId" TEXT NOT NULL,
    "fecha" TIMESTAMP(3) NOT NULL,
    "monedaId" TEXT NOT NULL,
    "cotizacionId" TEXT,
    "total" DECIMAL(18,2) NOT NULL,
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Compra_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CompraItem" (
    "id" TEXT NOT NULL,
    "compraId" TEXT NOT NULL,
    "productoId" TEXT NOT NULL,
    "cantidad" DECIMAL(18,4) NOT NULL,
    "unidadId" TEXT NOT NULL,
    "precioUnitario" DECIMAL(18,2) NOT NULL,
    "bonificacionPct" DECIMAL(5,4),

    CONSTRAINT "CompraItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Cliente" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "cuit" TEXT,
    "contacto" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Cliente_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TipoContrato" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,

    CONSTRAINT "TipoContrato_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ContratoVenta" (
    "id" TEXT NOT NULL,
    "clienteId" TEXT NOT NULL,
    "tipoId" TEXT NOT NULL,
    "fecha" TIMESTAMP(3) NOT NULL,
    "monedaId" TEXT NOT NULL,
    "precioReferencia" DECIMAL(18,2),
    "cantidadPactadaTn" DECIMAL(18,4),
    "vencimiento" TIMESTAMP(3),
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "ContratoVenta_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Moneda" (
    "id" TEXT NOT NULL,
    "codigo" TEXT NOT NULL,
    "descripcion" TEXT,

    CONSTRAINT "Moneda_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Cotizacion" (
    "id" TEXT NOT NULL,
    "fecha" TIMESTAMP(3) NOT NULL,
    "base" TEXT NOT NULL,
    "contra" TEXT NOT NULL,
    "valor" DECIMAL(18,4) NOT NULL,

    CONSTRAINT "Cotizacion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Venta" (
    "id" TEXT NOT NULL,
    "clienteId" TEXT NOT NULL,
    "contratoId" TEXT,
    "fecha" TIMESTAMP(3) NOT NULL,
    "monedaId" TEXT NOT NULL,
    "cotizacionId" TEXT NOT NULL,
    "flete" DECIMAL(18,2),
    "descuentoMonto" DECIMAL(18,2),
    "descuentoPct" DECIMAL(5,4),
    "descuentoHumedadPct" DECIMAL(5,4),
    "total" DECIMAL(18,2) NOT NULL,
    "notas" TEXT,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Venta_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VentaItem" (
    "id" TEXT NOT NULL,
    "ventaId" TEXT NOT NULL,
    "productoId" TEXT NOT NULL,
    "calidadId" TEXT,
    "humedad" DECIMAL(18,4),
    "cantidadTn" DECIMAL(18,4) NOT NULL,
    "precioUnitario" DECIMAL(18,2) NOT NULL,
    "ubicacionSiloId" TEXT,
    "referenciaStockId" TEXT,

    CONSTRAINT "VentaItem_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Campo_nombre_key" ON "Campo"("nombre");

-- CreateIndex
CREATE INDEX "Lote_campoId_idx" ON "Lote"("campoId");

-- CreateIndex
CREATE UNIQUE INDEX "Lote_campoId_nombre_key" ON "Lote"("campoId", "nombre");

-- CreateIndex
CREATE INDEX "CultivoPlan_loteId_campania_idx" ON "CultivoPlan"("loteId", "campania");

-- CreateIndex
CREATE UNIQUE INDEX "UnidadMedida_codigo_key" ON "UnidadMedida"("codigo");

-- CreateIndex
CREATE UNIQUE INDEX "CategoriaProducto_nombre_key" ON "CategoriaProducto"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "Producto_nombre_key" ON "Producto"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "Deposito_nombre_key" ON "Deposito"("nombre");

-- CreateIndex
CREATE INDEX "InventarioInsumo_productoId_idx" ON "InventarioInsumo"("productoId");

-- CreateIndex
CREATE INDEX "MovimientoInventario_productoId_fecha_idx" ON "MovimientoInventario"("productoId", "fecha");

-- CreateIndex
CREATE UNIQUE INDEX "TipoActividad_codigo_key" ON "TipoActividad"("codigo");

-- CreateIndex
CREATE UNIQUE INDEX "EstadoActividad_codigo_key" ON "EstadoActividad"("codigo");

-- CreateIndex
CREATE UNIQUE INDEX "Calidad_cultivo_codigo_key" ON "Calidad"("cultivo", "codigo");

-- CreateIndex
CREATE INDEX "Actividad_loteId_tipoId_estadoId_fechaInicio_idx" ON "Actividad"("loteId", "tipoId", "estadoId", "fechaInicio");

-- CreateIndex
CREATE INDEX "ActividadProducto_actividadId_idx" ON "ActividadProducto"("actividadId");

-- CreateIndex
CREATE INDEX "ActividadManoObra_actividadId_idx" ON "ActividadManoObra"("actividadId");

-- CreateIndex
CREATE UNIQUE INDEX "Maquinaria_nombre_key" ON "Maquinaria"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "TipoMantenimiento_codigo_key" ON "TipoMantenimiento"("codigo");

-- CreateIndex
CREATE INDEX "Mantenimiento_maquinariaId_tipoId_programadoPara_idx" ON "Mantenimiento"("maquinariaId", "tipoId", "programadoPara");

-- CreateIndex
CREATE INDEX "UsoMaquinaria_actividadId_idx" ON "UsoMaquinaria"("actividadId");

-- CreateIndex
CREATE UNIQUE INDEX "Silo_nombre_key" ON "Silo"("nombre");

-- CreateIndex
CREATE INDEX "UbicacionSilo_siloId_idx" ON "UbicacionSilo"("siloId");

-- CreateIndex
CREATE UNIQUE INDEX "UbicacionSilo_siloId_celda_nivel_key" ON "UbicacionSilo"("siloId", "celda", "nivel");

-- CreateIndex
CREATE INDEX "StockCosecha_productoId_ubicacionSiloId_calidadId_idx" ON "StockCosecha"("productoId", "ubicacionSiloId", "calidadId");

-- CreateIndex
CREATE INDEX "MovimientoCosecha_productoId_fecha_idx" ON "MovimientoCosecha"("productoId", "fecha");

-- CreateIndex
CREATE INDEX "Cosecha_loteId_fecha_idx" ON "Cosecha"("loteId", "fecha");

-- CreateIndex
CREATE UNIQUE INDEX "CategoriaProveedor_codigo_key" ON "CategoriaProveedor"("codigo");

-- CreateIndex
CREATE UNIQUE INDEX "Proveedor_nombre_key" ON "Proveedor"("nombre");

-- CreateIndex
CREATE INDEX "Compra_proveedorId_fecha_idx" ON "Compra"("proveedorId", "fecha");

-- CreateIndex
CREATE INDEX "CompraItem_compraId_idx" ON "CompraItem"("compraId");

-- CreateIndex
CREATE UNIQUE INDEX "Cliente_nombre_key" ON "Cliente"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "TipoContrato_codigo_key" ON "TipoContrato"("codigo");

-- CreateIndex
CREATE INDEX "ContratoVenta_clienteId_tipoId_idx" ON "ContratoVenta"("clienteId", "tipoId");

-- CreateIndex
CREATE UNIQUE INDEX "Moneda_codigo_key" ON "Moneda"("codigo");

-- CreateIndex
CREATE UNIQUE INDEX "Cotizacion_fecha_base_contra_key" ON "Cotizacion"("fecha", "base", "contra");

-- CreateIndex
CREATE INDEX "Venta_clienteId_fecha_idx" ON "Venta"("clienteId", "fecha");

-- CreateIndex
CREATE INDEX "VentaItem_ventaId_idx" ON "VentaItem"("ventaId");

-- AddForeignKey
ALTER TABLE "Lote" ADD CONSTRAINT "Lote_campoId_fkey" FOREIGN KEY ("campoId") REFERENCES "Campo"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CultivoPlan" ADD CONSTRAINT "CultivoPlan_loteId_fkey" FOREIGN KEY ("loteId") REFERENCES "Lote"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Producto" ADD CONSTRAINT "Producto_categoriaId_fkey" FOREIGN KEY ("categoriaId") REFERENCES "CategoriaProducto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Producto" ADD CONSTRAINT "Producto_unidadBaseId_fkey" FOREIGN KEY ("unidadBaseId") REFERENCES "UnidadMedida"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InventarioInsumo" ADD CONSTRAINT "InventarioInsumo_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InventarioInsumo" ADD CONSTRAINT "InventarioInsumo_depositoId_fkey" FOREIGN KEY ("depositoId") REFERENCES "Deposito"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoInventario" ADD CONSTRAINT "MovimientoInventario_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoInventario" ADD CONSTRAINT "MovimientoInventario_unidadId_fkey" FOREIGN KEY ("unidadId") REFERENCES "UnidadMedida"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoInventario" ADD CONSTRAINT "MovimientoInventario_actividadId_fkey" FOREIGN KEY ("actividadId") REFERENCES "Actividad"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoInventario" ADD CONSTRAINT "MovimientoInventario_compraItemId_fkey" FOREIGN KEY ("compraItemId") REFERENCES "CompraItem"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_loteId_fkey" FOREIGN KEY ("loteId") REFERENCES "Lote"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_cultivoPlanId_fkey" FOREIGN KEY ("cultivoPlanId") REFERENCES "CultivoPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_tipoId_fkey" FOREIGN KEY ("tipoId") REFERENCES "TipoActividad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_estadoId_fkey" FOREIGN KEY ("estadoId") REFERENCES "EstadoActividad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Actividad" ADD CONSTRAINT "Actividad_unidadMedidaId_fkey" FOREIGN KEY ("unidadMedidaId") REFERENCES "UnidadMedida"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActividadProducto" ADD CONSTRAINT "ActividadProducto_actividadId_fkey" FOREIGN KEY ("actividadId") REFERENCES "Actividad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActividadProducto" ADD CONSTRAINT "ActividadProducto_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActividadProducto" ADD CONSTRAINT "ActividadProducto_unidadId_fkey" FOREIGN KEY ("unidadId") REFERENCES "UnidadMedida"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActividadManoObra" ADD CONSTRAINT "ActividadManoObra_actividadId_fkey" FOREIGN KEY ("actividadId") REFERENCES "Actividad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Mantenimiento" ADD CONSTRAINT "Mantenimiento_maquinariaId_fkey" FOREIGN KEY ("maquinariaId") REFERENCES "Maquinaria"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Mantenimiento" ADD CONSTRAINT "Mantenimiento_tipoId_fkey" FOREIGN KEY ("tipoId") REFERENCES "TipoMantenimiento"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsoMaquinaria" ADD CONSTRAINT "UsoMaquinaria_actividadId_fkey" FOREIGN KEY ("actividadId") REFERENCES "Actividad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UsoMaquinaria" ADD CONSTRAINT "UsoMaquinaria_maquinariaId_fkey" FOREIGN KEY ("maquinariaId") REFERENCES "Maquinaria"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UbicacionSilo" ADD CONSTRAINT "UbicacionSilo_siloId_fkey" FOREIGN KEY ("siloId") REFERENCES "Silo"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StockCosecha" ADD CONSTRAINT "StockCosecha_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StockCosecha" ADD CONSTRAINT "StockCosecha_ubicacionSiloId_fkey" FOREIGN KEY ("ubicacionSiloId") REFERENCES "UbicacionSilo"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StockCosecha" ADD CONSTRAINT "StockCosecha_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_ubicacionSiloId_fkey" FOREIGN KEY ("ubicacionSiloId") REFERENCES "UbicacionSilo"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_cosechaId_fkey" FOREIGN KEY ("cosechaId") REFERENCES "Cosecha"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_ventaItemId_fkey" FOREIGN KEY ("ventaItemId") REFERENCES "VentaItem"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Cosecha" ADD CONSTRAINT "Cosecha_loteId_fkey" FOREIGN KEY ("loteId") REFERENCES "Lote"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Cosecha" ADD CONSTRAINT "Cosecha_cultivoPlanId_fkey" FOREIGN KEY ("cultivoPlanId") REFERENCES "CultivoPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Cosecha" ADD CONSTRAINT "Cosecha_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Cosecha" ADD CONSTRAINT "Cosecha_ubicacionSiloId_fkey" FOREIGN KEY ("ubicacionSiloId") REFERENCES "UbicacionSilo"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Proveedor" ADD CONSTRAINT "Proveedor_categoriaId_fkey" FOREIGN KEY ("categoriaId") REFERENCES "CategoriaProveedor"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Compra" ADD CONSTRAINT "Compra_proveedorId_fkey" FOREIGN KEY ("proveedorId") REFERENCES "Proveedor"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Compra" ADD CONSTRAINT "Compra_monedaId_fkey" FOREIGN KEY ("monedaId") REFERENCES "Moneda"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Compra" ADD CONSTRAINT "Compra_cotizacionId_fkey" FOREIGN KEY ("cotizacionId") REFERENCES "Cotizacion"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_compraId_fkey" FOREIGN KEY ("compraId") REFERENCES "Compra"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_unidadId_fkey" FOREIGN KEY ("unidadId") REFERENCES "UnidadMedida"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContratoVenta" ADD CONSTRAINT "ContratoVenta_clienteId_fkey" FOREIGN KEY ("clienteId") REFERENCES "Cliente"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContratoVenta" ADD CONSTRAINT "ContratoVenta_tipoId_fkey" FOREIGN KEY ("tipoId") REFERENCES "TipoContrato"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ContratoVenta" ADD CONSTRAINT "ContratoVenta_monedaId_fkey" FOREIGN KEY ("monedaId") REFERENCES "Moneda"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Venta" ADD CONSTRAINT "Venta_clienteId_fkey" FOREIGN KEY ("clienteId") REFERENCES "Cliente"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Venta" ADD CONSTRAINT "Venta_contratoId_fkey" FOREIGN KEY ("contratoId") REFERENCES "ContratoVenta"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Venta" ADD CONSTRAINT "Venta_monedaId_fkey" FOREIGN KEY ("monedaId") REFERENCES "Moneda"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Venta" ADD CONSTRAINT "Venta_cotizacionId_fkey" FOREIGN KEY ("cotizacionId") REFERENCES "Cotizacion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VentaItem" ADD CONSTRAINT "VentaItem_ventaId_fkey" FOREIGN KEY ("ventaId") REFERENCES "Venta"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VentaItem" ADD CONSTRAINT "VentaItem_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VentaItem" ADD CONSTRAINT "VentaItem_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VentaItem" ADD CONSTRAINT "VentaItem_ubicacionSiloId_fkey" FOREIGN KEY ("ubicacionSiloId") REFERENCES "UbicacionSilo"("id") ON DELETE SET NULL ON UPDATE CASCADE;
