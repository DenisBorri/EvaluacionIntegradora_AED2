Algoritmo VecinoMasProximo
    // Definición de estructuras mediante arreglos
    Dimension sucursalesX[4], sucursalesY[4]
    Definir sucursalesX, sucursalesY, pcX, pcY Como Real
    Definir distMinima, distActual Como Real
    Definir posVecino, i Como Entero
    
    // Carga de datos de prueba (Sucursales A, B, C, D)
    sucursalesX[1] <- 1.0; sucursalesY[1] <- 2.0
    sucursalesX[2] <- 4.0; sucursalesY[2] <- 4.0
    sucursalesX[3] <- 5.0; sucursalesY[3] <- 1.0
    sucursalesX[4] <- 3.0; sucursalesY[4] <- 3.0 // Punto (3,3) esperado
    
    // Punto de consulta Pc (por ejemplo, ubicación del pedido)
    pcX <- 2.0
    pcY <- 3.0
    
    // Inicialización con el primer punto
    distMinima <- Raiz((pcX - sucursalesX[1])^2 + (pcY - sucursalesY[1])^2)
    posVecino <- 1
    
    // Bucle para comparar con el resto de las sucursales (Fuerza Bruta)
    Para i <- 2 Hasta 4 Con Paso 1 Hacer
        distActual <- Raiz((pcX - sucursalesX[i])^2 + (pcY - sucursalesY[i])^2)
        Si distActual < distMinima Entonces
            distMinima <- distActual
            posVecino <- i
        FinSi
    FinPara
    
    // Mostrar resultados
    Escribir "El vecino mas proximo a (", pcX, ", ", pcY, ") es la sucursal ", posVecino
    Escribir "Ubicada en: (", sucursalesX[posVecino], ", ", sucursalesY[posVecino], ")"
FinAlgoritmo