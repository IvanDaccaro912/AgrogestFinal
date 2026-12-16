-- CreateEnum
CREATE TYPE "CompraEstado" AS ENUM ('BORRADOR', 'CONFIRMADA', 'ANULADA');

-- CreateEnum
CREATE TYPE "PagoEstado" AS ENUM ('PENDIENTE', 'PARCIAL', 'PAGADO');

-- CreateEnum
CREATE TYPE "CompraItemTipo" AS ENUM ('INSUMO', 'MAQUINARIA', 'SERVICIO');

-- DropForeignKey
ALTER TABLE "public"."CompraItem" DROP CONSTRAINT "CompraItem_productoId_fkey";

-- AlterTable
ALTER TABLE "Compra" ADD COLUMN     "anuladaAt" TIMESTAMP(3),
ADD COLUMN     "confirmadaAt" TIMESTAMP(3),
ADD COLUMN     "estado" "CompraEstado" NOT NULL DEFAULT 'BORRADOR',
ADD COLUMN     "pagoEstado" "PagoEstado" NOT NULL DEFAULT 'PENDIENTE',
ALTER COLUMN "total" SET DEFAULT 0;

-- AlterTable
ALTER TABLE "CompraItem" ADD COLUMN     "actividadId" TEXT,
ADD COLUMN     "cultivoPlanId" TEXT,
ADD COLUMN     "descripcion" TEXT,
ADD COLUMN     "maquinariaId" TEXT,
ADD COLUMN     "tipo" "CompraItemTipo" NOT NULL DEFAULT 'INSUMO',
ALTER COLUMN "productoId" DROP NOT NULL;

-- CreateIndex
CREATE INDEX "Compra_estado_fecha_idx" ON "Compra"("estado", "fecha");

-- CreateIndex
CREATE INDEX "CompraItem_tipo_idx" ON "CompraItem"("tipo");

-- CreateIndex
CREATE INDEX "CompraItem_productoId_idx" ON "CompraItem"("productoId");

-- CreateIndex
CREATE INDEX "CompraItem_maquinariaId_idx" ON "CompraItem"("maquinariaId");

-- CreateIndex
CREATE INDEX "CompraItem_cultivoPlanId_idx" ON "CompraItem"("cultivoPlanId");

-- CreateIndex
CREATE INDEX "CompraItem_actividadId_idx" ON "CompraItem"("actividadId");

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_maquinariaId_fkey" FOREIGN KEY ("maquinariaId") REFERENCES "Maquinaria"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_cultivoPlanId_fkey" FOREIGN KEY ("cultivoPlanId") REFERENCES "CultivoPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CompraItem" ADD CONSTRAINT "CompraItem_actividadId_fkey" FOREIGN KEY ("actividadId") REFERENCES "Actividad"("id") ON DELETE SET NULL ON UPDATE CASCADE;
