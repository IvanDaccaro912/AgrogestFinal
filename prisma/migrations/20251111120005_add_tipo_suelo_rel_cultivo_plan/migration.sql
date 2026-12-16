-- DropForeignKey
ALTER TABLE "public"."CultivoPlan" DROP CONSTRAINT "CultivoPlan_loteId_fkey";

-- AlterTable
ALTER TABLE "Lote" ADD COLUMN     "cultivoPlanId" TEXT,
ADD COLUMN     "tipoSueloId" TEXT;

-- CreateTable
CREATE TABLE "TipoSuelo" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "descripcion" TEXT,

    CONSTRAINT "TipoSuelo_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "TipoSuelo_nombre_key" ON "TipoSuelo"("nombre");

-- AddForeignKey
ALTER TABLE "Lote" ADD CONSTRAINT "Lote_cultivoPlanId_fkey" FOREIGN KEY ("cultivoPlanId") REFERENCES "CultivoPlan"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Lote" ADD CONSTRAINT "Lote_tipoSueloId_fkey" FOREIGN KEY ("tipoSueloId") REFERENCES "TipoSuelo"("id") ON DELETE SET NULL ON UPDATE CASCADE;
