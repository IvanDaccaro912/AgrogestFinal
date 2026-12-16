/*
  Warnings:

  - You are about to drop the column `esCosecha` on the `Producto` table. All the data in the column will be lost.
  - You are about to drop the column `esInsumo` on the `Producto` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[tipo,nombre]` on the table `CategoriaProducto` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[tipo,nombre]` on the table `Producto` will be added. If there are existing duplicate values, this will fail.
  - Changed the type of `tipo` on the `CategoriaProducto` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Added the required column `tipo` to the `Producto` table without a default value. This is not possible if the table is not empty.

*/
-- CreateEnum
CREATE TYPE "CategoriaTipo" AS ENUM ('INSUMO', 'COSECHA', 'MAQUINARIA', 'OTRO');

-- CreateEnum
CREATE TYPE "ProductoTipo" AS ENUM ('INSUMO', 'COSECHA', 'MAQUINARIA', 'OTRO');

-- DropIndex
DROP INDEX "public"."CategoriaProducto_nombre_key";

-- DropIndex
DROP INDEX "public"."Producto_nombre_key";

-- AlterTable
ALTER TABLE "CategoriaProducto" DROP COLUMN "tipo",
ADD COLUMN     "tipo" "CategoriaTipo" NOT NULL;

-- AlterTable
ALTER TABLE "Producto" DROP COLUMN "esCosecha",
DROP COLUMN "esInsumo",
ADD COLUMN     "tipo" "ProductoTipo" NOT NULL;

-- CreateIndex
CREATE UNIQUE INDEX "CategoriaProducto_tipo_nombre_key" ON "CategoriaProducto"("tipo", "nombre");

-- CreateIndex
CREATE UNIQUE INDEX "Producto_tipo_nombre_key" ON "Producto"("tipo", "nombre");
