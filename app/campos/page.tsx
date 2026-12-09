import { Button } from "@/components/ui/button";

const campos = [
    { id: "1", nombre: "Campo1", ubicacion: "Santa Cruz", hectareas: "100" },
    { id: "2", nombre: "Campo2", ubicacion: "Cordoba", hectareas: "200" },
    { id: "3", nombre: "Campo3", ubicacion: "Neuquen", hectareas: "50" },
]

export default function Campos() {
    return (
        <div className="p-6">
            <h1 className="text-3xl font-bold">Campos</h1>
            <p className="mt-2">esta pagina es para la gestion de los campos</p>
            <Button>Nuevo campo</Button>

            <ul className="mt-4">
                {campos.map((campo) => (
                    <li key={campo.id}>
                        {campo.nombre} - {campo.ubicacion} - {campo.hectareas} ha
                    </li>
                ))
                }
            </ul>
        </div>
    );
}