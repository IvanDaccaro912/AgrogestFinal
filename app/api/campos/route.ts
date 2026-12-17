import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { z } from "zod";

const reglasCampo = z.object({
    nombre: z.string().trim().min(1, "Falta el nombre"),
    ubicacion: z.string().trim().min(1, "Falta la ubicación"),
    hectareas: z.coerce
        .number({ invalid_type_error: "La cantidad de hectáreas tienen que ser definidas por números" })
        .positive("La cantidad de hectáreas debe ser mayor a cero")
});

export async function GET() {
    const campos = await prisma.campo.findMany({
        where: { deletedAt: null },
        orderBy: { nombre: "asc" },
    });

    return NextResponse.json({ data: campos });

}

export async function POST(pedidos: Request) {
    const datos = await pedidos.json();

    const revision = reglasCampo.safeParse(datos);

    if (!revision.success) {
        return NextResponse.json({ error: revision.error.issues[0].message }, { status: 400 });
    }

    const repetido = await prisma.campo.findUnique({
        where: { nombre: revision.data.nombre },
    });

    if (repetido) {
        return NextResponse.json({ error: "Ya existe un campo con ese nombre" }, { status: 400 });
    }

    const campo = await prisma.campo.create({
        data: revision.data,

    })

    return NextResponse.json({ data: campo }, { status: 201 });

}

