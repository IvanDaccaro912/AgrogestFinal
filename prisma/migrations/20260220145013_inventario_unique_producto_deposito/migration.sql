/*
  Warnings:

  - A unique constraint covering the columns `[productoId,depositoId]` on the table `InventarioInsumo` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateIndex
CREATE UNIQUE INDEX "InventarioInsumo_productoId_depositoId_key" ON "InventarioInsumo"("productoId", "depositoId");
