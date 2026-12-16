/*
  Warnings:

  - A unique constraint covering the columns `[productoId,ubicacionSiloId,calidadId]` on the table `StockCosecha` will be added. If there are existing duplicate values, this will fail.

*/
-- AlterTable
ALTER TABLE "InventarioInsumo" ADD COLUMN     "maxStock" DECIMAL(18,4);

-- CreateIndex
CREATE UNIQUE INDEX "StockCosecha_productoId_ubicacionSiloId_calidadId_key" ON "StockCosecha"("productoId", "ubicacionSiloId", "calidadId");
