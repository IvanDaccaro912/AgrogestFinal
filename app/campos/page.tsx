"use client";

import { Button } from "@/components/ui/button";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { useEffect, useState } from "react";
import { Input } from "@/components/ui/input";

type Campo = { id: string; nombre: string, ubicacion: string; hectareas: string }

export default function Campos() {
    const [campos, setCampos] = useState<Campo[]>([]);

    const [nombre, setNombre] = useState("");
    const [ubicacion, setUbicacion] = useState("");
    const [hectareas, setHectareas] = useState("");
    const [error, setError] = useState("");

    async function agregar() {

        const respuesta = await fetch("/api/campos", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ nombre, ubicacion, hectareas }),
        })

        if (!respuesta.ok) {
            const json = await respuesta.json();
            setError(json.error);
            return;
        }

        setError("");

        setNombre("");
        setUbicacion("");
        setHectareas("");
        cargar();
    };

    async function borrar(id: string) {
        if (!confirm("¿Seguro querés borrar este Campo?")) return;

        await fetch("/api/campos/" + id, { method: "DELETE" });
        cargar();

    }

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
            <p className="mt-2">esta página es para la gestion de los campos</p>
            <div className="mt-4 flex gap-2">
                <Input value={nombre} onChange={(e) => setNombre(e.target.value)} placeholder="Nombre"></Input>
                <Input value={ubicacion} onChange={(e) => setUbicacion(e.target.value)} placeholder="Ubicación"></Input>
                <Input value={hectareas} onChange={(e) => setHectareas(e.target.value)} placeholder="Hectáreas"></Input>
                <Button onClick={agregar}>Agregar</Button>
            </div>

            {error && <p className="mt-2 text-red-600">{error}</p>}

            <Table>
                <TableHeader>
                    <TableRow>
                        <TableHead>Campo</TableHead>
                        <TableHead>Ubicación</TableHead>
                        <TableHead>Hectáreas</TableHead>
                        <TableHead>Acciones</TableHead>
                    </TableRow>
                </TableHeader>
                <TableBody>
                    {campos.map((campo) => (
                        <TableRow key={campo.id}>
                            <TableCell>{campo.nombre}</TableCell>
                            <TableCell>{campo.ubicacion}</TableCell>
                            <TableCell>{campo.hectareas}</TableCell>
                            <TableCell>
                                <Button variant="destructive" onClick={() => borrar(campo.id)}>Borrar</Button>
                            </TableCell>
                        </TableRow>
                    ))}
                </TableBody>
            </Table>
        </div>
    );



}