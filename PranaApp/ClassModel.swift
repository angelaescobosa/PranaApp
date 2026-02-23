
import Foundation

struct PranaClass: Identifiable {
    let id = UUID()
    let name: String
    let instructor: String
    let schedule: String
    let level: String
    let type: String
    let location: String
    let description: String
    let imageName: String
}

let sampleClasses = [
    PranaClass(
        name: "Telas Avanzados",
        instructor: "Nicole Guerrero",
        schedule: "Lunes y Miércoles 7:00 - 8:15 PM",
        level: "Avanzados",
        type: "Telas",
        location: "San Javier",
        description: "Clase enfocada en técnicas avanzadas, fuerza, figuras y caídas en Telas.",
        imageName: "telas"
    ),
    PranaClass(
        name: "Aeroyoga",
        instructor: "Roxana Torres",
        schedule: "Miercoles y Viernes 9:00 AM",
        level: "Principiante / Intermedio",
        type: "Yoga",
        location: "Yadu",
        description: "Clase de yoga en suspensión enfocada en la respiración, flexibilidad y relajación.",
        imageName: "yoga"
    ),
    PranaClass(
        name: "Telas Principiantes",
        instructor: "Roxana Torres",
        schedule: "Lunes y Miércoles 5:00 - 6:00 PM",
        level: "Principiante",
        type: "Telas",
        location: "Yadu",
        description: "Clase enfocada en técnica básicas, fuerza y figuras iniciales en tela aérea y columpio.",
        imageName: "yadu"
    ),
    PranaClass(
        name: "Danza Contemporánea",
        instructor: "Roxana Torres",
        schedule: "Lunes y Miércoles 6:00 - 7:00 PM",
        level: "Principiante",
        type: "Danza",
        location: "San Alberto",
        description: "Clase enfocada en técnica básicas, fuerza y alineación, preparación basica en piso para tener mejor forma en la tela.",
        imageName: "danza"
    ),
    PranaClass(
        name: "Jazz Babies",
        instructor: "Roxana Torres",
        schedule: "Martes y Jueves 3:00 - 4:00 PM",
        level: "Principiante",
        type: "Danza",
        location: "San Alberto",
        description: "Clase para babies, danza para niñas entre 4 y 6 años, para fomentar la disciplina con diversión y creatividad.",
        imageName: "babies"
    ),
    PranaClass(
        name: "Aro",
        instructor: "Jesús Arenas",
        schedule: "Lunes 7:00 - 8:15 PM",
        level: "Intermedio / Avanzado",
        type: "Telas",
        location: "San Javier",
        description: "Clase para babies, danza para niñas entre 4 y 6 años, para fomentar la disciplina con diversión y creatividad.",
        imageName: "aro"
    )
]
