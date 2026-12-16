-- Lista de trabajadores con su tarifa por hora (pedido de Iván y Claudio). Solo agrega: una tabla
-- nueva y una columna opcional en ActividadManoObra; no cambia ni borra datos existentes.

-- AlterTable
ALTER TABLE "ActividadManoObra" ADD COLUMN     "trabajadorId" TEXT;

-- CreateTable
CREATE TABLE "Trabajador" (
    "id" TEXT NOT NULL,
    "nombre" TEXT NOT NULL,
    "tipo" TEXT,
    "tarifaHora" DECIMAL(18,2) NOT NULL,
    "telefono" TEXT,
    "notas" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Trabajador_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "Trabajador_nombre_idx" ON "Trabajador"("nombre");

-- CreateIndex
CREATE INDEX "ActividadManoObra_trabajadorId_idx" ON "ActividadManoObra"("trabajadorId");

-- AddForeignKey
ALTER TABLE "ActividadManoObra" ADD CONSTRAINT "ActividadManoObra_trabajadorId_fkey" FOREIGN KEY ("trabajadorId") REFERENCES "Trabajador"("id") ON DELETE SET NULL ON UPDATE CASCADE;
