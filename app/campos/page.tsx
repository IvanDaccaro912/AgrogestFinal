"use client";

import { Button } from "@/components/ui/button";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import { useState } from "react";
import { Input } from "@/components/ui/input";



export default function Campos() {
    const [campos, setCampos] = useState(

        [
            { id: "1", nombre: "Campo1", ubicacion: "Santa Cruz", hectareas: 100 },
            { id: "2", nombre: "Campo2", ubicacion: "Cordoba", hectareas: 200 },
            { id: "3", nombre: "Campo3", ubicacion: "Neuquen", hectareas: 50 },
        ]);

    const [nombre, setNombre] = useState("")
    const [ubicacion, setUbicacion] = useState("")
    const [hectareas, setHectareas] = useState("")

    function agregar() {
        setCampos([...campos, { id: String(campos.length +1), nombre: nombre, ubicacion: ubicacion, hectareas: Number(hectareas)},

        ]);
        setNombre("");
        setUbicacion("");
        setHectareas("");
    };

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