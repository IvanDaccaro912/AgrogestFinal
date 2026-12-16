-- Quién hace cada mantenimiento y cuántas horas lleva (pedido de Iván y Claudio, 2/11/2026). Solo
-- agrega columnas: no cambia ni borra datos. El nombre sigue en "responsable" (también para alguien
-- que no está en la lista de trabajadores).

-- AlterTable
ALTER TABLE "Mantenimiento" ADD COLUMN     "horasEstimadas" DECIMAL(18,4),
ADD COLUMN     "horasTrabajo" DECIMAL(18,4),
ADD COLUMN     "trabajadorId" TEXT;

-- AddForeignKey
ALTER TABLE "Mantenimiento" ADD CONSTRAINT "Mantenimiento_trabajadorId_fkey" FOREIGN KEY ("trabajadorId") REFERENCES "Trabajador"("id") ON DELETE SET NULL ON UPDATE CASCADE;
