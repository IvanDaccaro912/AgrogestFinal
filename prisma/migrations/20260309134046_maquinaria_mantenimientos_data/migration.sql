-- CreateEnum
CREATE TYPE "MntEstado" AS ENUM ('PROGRAMADO', 'EN_PROGRESO', 'COMPLETADO', 'CANCELADO');

-- AlterTable
ALTER TABLE "Mantenimiento" ADD COLUMN     "costoArs" DECIMAL(18,2),
ADD COLUMN     "estado" "MntEstado" NOT NULL DEFAULT 'PROGRAMADO',
ADD COLUMN     "horasAlEjecutar" DECIMAL(18,4),
ADD COLUMN     "responsable" TEXT;

-- AlterTable
ALTER TABLE "Maquinaria" ADD COLUMN     "alertaPreviaDias" INTEGER,
ADD COLUMN     "alertaPreviaHoras" DECIMAL(18,4);

-- CreateIndex
CREATE INDEX "Mantenimiento_maquinariaId_estado_idx" ON "Mantenimiento"("maquinariaId", "estado");
