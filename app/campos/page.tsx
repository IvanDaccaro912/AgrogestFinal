"use client";

import { Button } from "@/components/ui/button";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { useEffect, useState } from "react";
import { Input } from "@/components/ui/input";

type Campo = { id: string; nombre: string, ubicacion: string; hectareas: string }

export default function Campos() {
    const [campos, setCampos] = useState<Campo[]>([]);

    const [nombre, setNombre] = useState("")
    const [ubicacion, setUbicacion] = useState("")
    const [hectareas, setHectareas] = useState("")

    async function agregar() {

        await fetch("/api/campos", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ nombre, ubicacion, hectareas }),
        })

        setNombre("");
        setUbicacion("");
        setHectareas("");
        cargar();
    };

    async function cargar() {
        const respuesta = await fetch("/api/campos");
        const json = await respuesta.json();
        setCampos(json.data);
    }

    useEffect(() => {
        cargar();
    }, []);

    return (
        <div className="p-6">
            <h1 className="text-3xl font-bold">Campos</h1>
            <p className="mt-2">esta pagina es para la gestion de los campos</p>
            <div className="mt-4 flex gap-2">
                <Input value={nombre} onChange={(e) => setNombre(e.target.value)} placeholder="Nombre"></Input>
                <Input value={ubicacion} onChange={(e) => setUbicacion(e.target.value)} placeholder="Ubicacion"></Input>
                <Input value={hectareas} onChange={(e) => setHectareas(e.target.value)} placeholder="Hectareas"></Input>
                <Button onClick={agregar}>Agregar</Button>
            </div>


            <Table>
                <TableHeader>
                    <TableRow>
                        <TableHead>Campo</TableHead>
                        <TableHead>Ubicacion</TableHead>
                        <TableHead>Hectareas</TableHead>
                    </TableRow>
                </TableHeader>
                <TableBody>
                    {campos.map((campo) => (
                        <TableRow key={campo.id}>
                            <TableCell>{campo.nombre}</TableCell>
                            <TableCell>{campo.ubicacion}</TableCell>
                            <TableCell>{campo.hectareas}</TableCell>
                        </TableRow>
                    ))}
                </TableBody>
            </Table>
        </div>
    );



}