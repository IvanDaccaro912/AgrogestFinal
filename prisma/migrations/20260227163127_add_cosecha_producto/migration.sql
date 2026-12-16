/*
  Warnings:

  - Added the required column `productoId` to the `Cosecha` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "Cosecha" ADD COLUMN     "productoId" TEXT NOT NULL;

-- CreateIndex
CREATE INDEX "Cosecha_productoId_fecha_idx" ON "Cosecha"("productoId", "fecha");

-- AddForeignKey
ALTER TABLE "Cosecha" ADD CONSTRAINT "Cosecha_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
