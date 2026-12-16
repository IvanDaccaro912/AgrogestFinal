import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";

export async function GET() {
    const campos = await prisma.campo.findMany({
        where: { deletedAt: null },
        orderBy: { nombre: "asc" },
    });

    return NextResponse.json({ data: campos });

}