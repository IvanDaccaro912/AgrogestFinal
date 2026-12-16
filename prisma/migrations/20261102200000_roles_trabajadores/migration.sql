-- Roles y trabajadores (decisiones de Iván, 2/11/2026). Solo agrega o afloja: no borra datos.
-- - Rol GERENTE: todo menos administrar usuarios.
-- - Cada trabajador tiene su usuario (usuarioId; null en los cargados antes hasta que se les dé uno).
-- - Forma de cobro y "vive en el campo", solo como dato: el programa no calcula sueldos, así que la
--   tarifa por hora deja de ser obligatoria (queda la de lo cargado antes).

-- CreateEnum
CREATE TYPE "FormaCobro" AS ENUM ('MENSUAL', 'POR_HORA', 'POR_TRABAJO', 'POR_PRODUCCION');

-- AlterEnum
ALTER TYPE "RolUsuario" ADD VALUE 'GERENTE';

-- AlterTable
ALTER TABLE "ActividadManoObra" ALTER COLUMN "tarifaHora" DROP NOT NULL;

-- AlterTable
ALTER TABLE "Trabajador" ADD COLUMN     "formaCobro" "FormaCobro",
ADD COLUMN     "usuarioId" TEXT,
ADD COLUMN     "viveEnCampo" BOOLEAN NOT NULL DEFAULT false,
ALTER COLUMN "tarifaHora" DROP NOT NULL;

-- CreateIndex
CREATE UNIQUE INDEX "Trabajador_usuarioId_key" ON "Trabajador"("usuarioId");

-- AddForeignKey
ALTER TABLE "Trabajador" ADD CONSTRAINT "Trabajador_usuarioId_fkey" FOREIGN KEY ("usuarioId") REFERENCES "Usuario"("id") ON DELETE SET NULL ON UPDATE CASCADE;
