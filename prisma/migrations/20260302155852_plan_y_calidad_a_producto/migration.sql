/*
  Warnings:

  - You are about to drop the column `cultivo` on the `Calidad` table. All the data in the column will be lost.
  - You are about to drop the column `cultivo` on the `CultivoPlan` table. All the data in the column will be lost.
  - The `estado` column on the `CultivoPlan` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - A unique constraint covering the columns `[productoId,codigo]` on the table `Calidad` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[loteId,campania,productoId]` on the table `CultivoPlan` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `productoId` to the `Calidad` table without a default value. This is not possible if the table is not empty.
  - Added the required column `productoId` to the `CultivoPlan` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "PlanEstado" AS ENUM ('PLANIFICADO', 'EN_CURSO', 'FINALIZADO', 'CANCELADO');

-- DropForeignKey
ALTER TABLE "public"."Lote" DROP CONSTRAINT "Lote_cultivoPlanId_fkey";

-- DropIndex
DROP INDEX "public"."Calidad_cultivo_codigo_key";

-- DropIndex
DROP INDEX "public"."CultivoPlan_loteId_campania_idx";

ALTER TABLE "public"."Calidad"
ADD COLUMN "productoId" TEXT;

ALTER TABLE "public"."CultivoPlan"
ADD COLUMN "productoId" TEXT;

ALTER TABLE "public"."CultivoPlan"
ADD COLUMN "estado_new" "PlanEstado" NOT NULL DEFAULT 'PLANIFICADO';

UPDATE "public"."CultivoPlan"
SET "estado_new" = (
  CASE upper(coalesce("estado",''))
    WHEN 'PLANIFICADO' THEN 'PLANIFICADO'
    WHEN 'PLANNED' THEN 'PLANIFICADO'
    WHEN 'EN_CURSO' THEN 'EN_CURSO'
    WHEN 'IN_PROGRESS' THEN 'EN_CURSO'
    WHEN 'FINALIZADO' THEN 'FINALIZADO'
    WHEN 'DONE' THEN 'FINALIZADO'
    WHEN 'CANCELADO' THEN 'CANCELADO'
    WHEN 'CANCELED' THEN 'CANCELADO'
    ELSE 'PLANIFICADO'
  END
)::"PlanEstado";

-- helper: normalizar acentos comunes (mínimo)
-- OJO: no es perfecto para todos los idiomas, pero sirve para Maíz
UPDATE "public"."Calidad" c
SET "productoId" = p."id"
FROM "public"."Producto" p
WHERE p."tipo" = 'COSECHA'::"ProductoTipo"
  AND lower(replace(p."nombre",'í','i')) = lower(replace(c."cultivo",'í','i'))
  AND c."productoId" IS NULL;

UPDATE "public"."CultivoPlan" cp
SET "productoId" = p."id"
FROM "public"."Producto" p
WHERE p."tipo" = 'COSECHA'::"ProductoTipo"
  AND lower(replace(p."nombre",'í','i')) = lower(replace(cp."cultivo",'í','i'))
  AND cp."productoId" IS NULL;

DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM "public"."Calidad" WHERE "productoId" IS NULL) THEN
    RAISE EXCEPTION 'Backfill falló: hay Calidades sin productoId (revisá cultivo vs Producto.nombre).';
  END IF;

  IF EXISTS (SELECT 1 FROM "public"."CultivoPlan" WHERE "productoId" IS NULL) THEN
    RAISE EXCEPTION 'Backfill falló: hay CultivoPlan sin productoId (revisá cultivo vs Producto.nombre).';
  END IF;
END $$;

ALTER TABLE "public"."Calidad"
ALTER COLUMN "productoId" SET NOT NULL;

ALTER TABLE "public"."CultivoPlan"
ALTER COLUMN "productoId" SET NOT NULL;

ALTER TABLE "public"."Calidad"
DROP COLUMN "cultivo";

ALTER TABLE "public"."CultivoPlan"
DROP COLUMN "cultivo";

ALTER TABLE "public"."CultivoPlan"
DROP COLUMN "estado";

ALTER TABLE "public"."CultivoPlan"
RENAME COLUMN "estado_new" TO "estado";

-- CreateIndex
CREATE INDEX "Calidad_productoId_idx" ON "Calidad"("productoId");

-- CreateIndex
CREATE UNIQUE INDEX "Calidad_productoId_codigo_key" ON "Calidad"("productoId", "codigo");

-- CreateIndex
CREATE INDEX "CultivoPlan_loteId_idx" ON "CultivoPlan"("loteId");

-- CreateIndex
CREATE INDEX "CultivoPlan_productoId_idx" ON "CultivoPlan"("productoId");

-- CreateIndex
CREATE UNIQUE INDEX "CultivoPlan_loteId_campania_productoId_key" ON "CultivoPlan"("loteId", "campania", "productoId");

-- AddForeignKey
ALTER TABLE "CultivoPlan" ADD CONSTRAINT "CultivoPlan_loteId_fkey" FOREIGN KEY ("loteId") REFERENCES "Lote"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CultivoPlan" ADD CONSTRAINT "CultivoPlan_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Calidad" ADD CONSTRAINT "Calidad_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
