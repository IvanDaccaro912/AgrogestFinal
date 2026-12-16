/*
  Warnings:

  - A unique constraint covering the columns `[codigoInterno]` on the table `Maquinaria` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[numeroSerie]` on the table `Maquinaria` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[patente]` on the table `Maquinaria` will be added. If there are existing duplicate values, this will fail.

*/
-- CreateEnum
CREATE TYPE "MaquinariaOrigenAlta" AS ENUM ('MANUAL', 'COMPRA');

-- DropIndex
DROP INDEX "public"."Maquinaria_nombre_key";

-- AlterTable
ALTER TABLE "CompraItem" ADD COLUMN     "metadata" JSONB;

-- AlterTable
ALTER TABLE "Maquinaria" ADD COLUMN     "anio" INTEGER,
ADD COLUMN     "codigoInterno" TEXT,
ADD COLUMN     "costoAdquisicionArs" DECIMAL(18,2),
ADD COLUMN     "fechaAdquisicion" TIMESTAMP(3),
ADD COLUMN     "marca" TEXT,
ADD COLUMN     "modelo" TEXT,
ADD COLUMN     "notas" TEXT,
ADD COLUMN     "numeroSerie" TEXT,
ADD COLUMN     "origenAlta" "MaquinariaOrigenAlta" NOT NULL DEFAULT 'MANUAL',
ADD COLUMN     "patente" TEXT,
ADD COLUMN     "periodicidadMantenimientoDias" INTEGER,
ADD COLUMN     "ubicacion" TEXT;

-- CreateIndex
CREATE UNIQUE INDEX "Maquinaria_codigoInterno_key" ON "Maquinaria"("codigoInterno");

-- CreateIndex
CREATE UNIQUE INDEX "Maquinaria_numeroSerie_key" ON "Maquinaria"("numeroSerie");

-- CreateIndex
CREATE UNIQUE INDEX "Maquinaria_patente_key" ON "Maquinaria"("patente");

-- CreateIndex
CREATE INDEX "Maquinaria_estado_idx" ON "Maquinaria"("estado");

-- CreateIndex
CREATE INDEX "Maquinaria_categoria_idx" ON "Maquinaria"("categoria");

-- CreateIndex
CREATE INDEX "Maquinaria_marca_idx" ON "Maquinaria"("marca");

-- CreateIndex
CREATE INDEX "Maquinaria_ubicacion_idx" ON "Maquinaria"("ubicacion");

-- CreateIndex
CREATE INDEX "Maquinaria_fechaAdquisicion_idx" ON "Maquinaria"("fechaAdquisicion");
