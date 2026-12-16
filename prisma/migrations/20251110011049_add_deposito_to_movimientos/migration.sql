-- AlterTable
ALTER TABLE "ActividadProducto" ADD COLUMN     "depositoId" TEXT;

-- AlterTable
ALTER TABLE "MovimientoInventario" ADD COLUMN     "actividadProductoId" TEXT;

-- AddForeignKey
ALTER TABLE "MovimientoInventario" ADD CONSTRAINT "MovimientoInventario_actividadProductoId_fkey" FOREIGN KEY ("actividadProductoId") REFERENCES "ActividadProducto"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActividadProducto" ADD CONSTRAINT "ActividadProducto_depositoId_fkey" FOREIGN KEY ("depositoId") REFERENCES "Deposito"("id") ON DELETE SET NULL ON UPDATE CASCADE;
