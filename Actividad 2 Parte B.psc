// Algoritmo de simulación de búsqueda en una página/nodo de un Árbol B (Orden m=3)
// Caso de uso: Catálogo de libros de una Biblioteca
Algoritmo BuscarEnArbolB
    // Definimos las estructuras simuladas de un nodo del árbol (Máximo 2 claves, 3 hijos)
    Dimensionar claves[2]
    Dimensionar hijos[3] // Contiene los identificadores de los nodos hijos (0 si es hoja)
    
    Definir claves, hijos, ID_Buscar, i, nodoDestino Como Entero
    Definir encontrado, esHoja Como Logico
    
    // ---- 1. SIMULACIÓN DE CARGA DEL NODO ACTUAL ----
    // Supongamos un nodo interno del árbol que contiene los libros con ID 35 y 65
    claves[1] <- 35
    claves[2] <- 65
    
    // Apuntadores ficticios a los nodos hijos de la base de datos
    hijos[1] <- 101 // Nodo hijo con libros cuyos IDs son menores a 35
    hijos[2] <- 102 // Nodo hijo con libros cuyos IDs están entre 35 y 65
    hijos[3] <- 103 // Nodo hijo con libros cuyos IDs son mayores a 65
    
    esHoja <- Falso // Indicamos si este nodo tiene hijos o es el último nivel
    
    // ---- 2. SOLICITUD DE BÚSQUEDA ----
    Escribir "Ingrese el ID del libro que desea buscar en el catálogo: "
    Leer ID_Buscar
    
    // ---- 3. LOGICA DEL ALGORITMO DE BÚSQUEDA ----
    encontrado <- Falso
    i <- 1
    
    // Avanzamos en el arreglo mientras el ID buscado sea mayor que la clave actual
    Mientras (i <= 2) Y (ID_Buscar > claves[i]) Hacer
        i <- i + 1
    FinMientras
    
    // Verificamos si salimos porque encontramos la clave exacta
    Si (i <= 2) Y (ID_Buscar = claves[i]) Entonces
        encontrado <- Verdadero
    FinSi
    
    // ---- 4. RESULTADO DE LA OPERACIÓN ----
    Si encontrado Entonces
        Escribir "¡Éxito! El libro con ID ", ID_Buscar, " se encontró en este nodo en la posición: ", i
    Sino
        Si esHoja Entonces
            // Si llegamos al final del árbol y no está, el libro no existe
            Escribir "El libro con ID ", ID_Buscar, " no existe en toda la biblioteca."
        Sino
            // El algoritmo determina hacia qué página del disco debe descender
            nodoDestino <- hijos[i]
            Escribir "El libro no está en este nodo. Por rangos, se debe seguir buscando en el nodo hijo ID: ", nodoDestino
        FinSi
    FinSi
    
FinAlgoritmo