/*
  Warnings:

  - You are about to drop the column `cotizacionId` on the `Compra` table. All the data in the column will be lost.
  - You are about to drop the column `cotizacionId` on the `Venta` table. All the data in the column will be lost.
  - You are about to drop the `Cotizacion` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "public"."Compra" DROP CONSTRAINT "Compra_cotizacionId_fkey";

-- DropForeignKey
ALTER TABLE "public"."Venta" DROP CONSTRAINT "Venta_cotizacionId_fkey";

-- AlterTable
ALTER TABLE "Compra" DROP COLUMN "cotizacionId";

-- AlterTable
ALTER TABLE "ContratoVenta" ADD COLUMN     "cotizacionValor" DECIMAL(18,4);

-- AlterTable
ALTER TABLE "Venta" DROP COLUMN "cotizacionId";

-- DropTable
DROP TABLE "public"."Cotizacion";
