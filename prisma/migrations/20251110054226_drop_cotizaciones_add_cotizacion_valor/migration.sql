-- DropForeignKey
ALTER TABLE "public"."Venta" DROP CONSTRAINT "Venta_cotizacionId_fkey";

-- AlterTable
ALTER TABLE "Compra" ADD COLUMN     "cotizacionValor" DECIMAL(18,4);

-- AlterTable
ALTER TABLE "Venta" ADD COLUMN     "cotizacionValor" DECIMAL(18,4),
ALTER COLUMN "cotizacionId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "Venta" ADD CONSTRAINT "Venta_cotizacionId_fkey" FOREIGN KEY ("cotizacionId") REFERENCES "Cotizacion"("id") ON DELETE SET NULL ON UPDATE CASCADE;
