import { NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";

export async function DELETE(pedidos: Request, { params }: {
    params: Promise<{ id: string }>
}) {
    const { id } = await params;
    await prisma.campo.update({
        where: { id },
        data: { deletedAt: new Date() },
    });

    return NextResponse.json({ data: { id } });
}