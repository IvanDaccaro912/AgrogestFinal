import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";

export async function GET() {
    const campos = await prisma.campo.findMany({
        where: { deletedAt: null },
        orderBy: { nombre: "asc" },
    });

    return NextResponse.json({ data: campos });

}

export async function POST(pedidos: Request) {
    const datos = await pedidos.json();

    const campo = await prisma.campo.create({
        data: { nombre: datos.nombre, ubicacion: datos.ubicacion, hectareas: datos.hectareas },

    })

    return NextResponse.json({ data: campo }, { status: 201 });

}