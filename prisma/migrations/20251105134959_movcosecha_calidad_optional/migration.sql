-- DropForeignKey
ALTER TABLE "public"."MovimientoCosecha" DROP CONSTRAINT "MovimientoCosecha_calidadId_fkey";

-- AlterTable
ALTER TABLE "MovimientoCosecha" ALTER COLUMN "calidadId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "MovimientoCosecha" ADD CONSTRAINT "MovimientoCosecha_calidadId_fkey" FOREIGN KEY ("calidadId") REFERENCES "Calidad"("id") ON DELETE SET NULL ON UPDATE CASCADE;
