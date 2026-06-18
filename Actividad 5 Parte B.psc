Algoritmo CifradoCesarCorrecto
    Definir mensaje, mensajeCifrado Como Cadena
    Definir i, pos, desplazamiento Como Entero
    Definir letra, alfabeto Como Cadena
    
    // El alfabeto tiene 27 letras (Índices del 1 al 27 en PSeInt)
    alfabeto <- "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ" 
    desplazamiento <- 3
    mensajeCifrado <- ""
    
    Escribir "Ingrese el mensaje en MAYÚSCULAS:"
    Leer mensaje
    
    // En PSeInt las cadenas se recorren de 1 hasta Longitud
    Para i <- 1 Hasta Longitud(mensaje) Con Paso 1 Hacer
        letra <- Subcadena(mensaje, i, i)
        
        // Buscar la posición de la letra (empezando en 1)
        pos <- 1
        Mientras pos <= 27 Y Subcadena(alfabeto, pos, pos) <> letra Hacer
            pos <- pos + 1
        FinMientras
        
        Si pos <= 27 Entonces
            // Ajuste de aritmética modular para índices basados en 1:
            // Se resta 1 para ir de 0 a 26, se aplica el módulo, y se suma 1 para volver al rango 1-27
            pos <- ((pos - 1 + desplazamiento) % 27) + 1
            mensajeCifrado <- mensajeCifrado + Subcadena(alfabeto, pos, pos)
        Sino
            // Si es un espacio o caracter que no está en el alfabeto, se deja igual
            mensajeCifrado <- mensajeCifrado + letra 
        FinSi
    FinPara
    
    Escribir "Mensaje Cifrado: ", mensajeCifrado
FinAlgoritmo