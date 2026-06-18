Algoritmo Optimizacion_Transporte_Logistica
    // 1. DEFINICIÓN DE ESTRUCTURAS
    // Tenemos 3 Orígenes (Centros de Almacenamiento) y 3 Destinos (Puntos de Venta)
    Dimension matrizCostos[3, 3]
    Dimension matrizAsignacion[3, 3]
    Dimension capacidadOrigen[3]
    Dimension demandaDestino[3]
    Dimension nombresOrigenes[3]
    Dimension nombresDestinos[3]
    
    Definir i, j, menorCosto, filaElegida, colElegida, asignacion Como Entero
    Definir costoTotal Como Real
    Definir totalCapacidad, totalDemanda Como Entero
    
    // Variables para controlar el fin del algoritmo
    Definir origenesAgotados, destinosSatisfechos Como Entero
    
    // 2. CONFIGURACIÓN DE LOS DATOS REALES DEL MODELO
    nombresOrigenes[1] <- "Centro Almacenamiento A"
    nombresOrigenes[2] <- "Centro Almacenamiento B"
    nombresOrigenes[3] <- "Centro Almacenamiento C"
    
    nombresDestinos[1] <- "Punto de Venta 1"
    nombresDestinos[2] <- "Punto de Venta 2"
    nombresDestinos[3] <- "Punto de Venta 3"
    
    // Costos de envío por unidad de Origen (filas) a Destino (columnas)
    matrizCostos[1, 1] <- 12; matrizCostos[1, 2] <- 10; matrizCostos[1, 3] <- 15
    matrizCostos[2, 1] <- 8;  matrizCostos[2, 2] <- 14; matrizCostos[2, 3] <- 9
    matrizCostos[3, 1] <- 16; matrizCostos[3, 2] <- 11; matrizCostos[3, 3] <- 13
    
    // Inicializar matriz de asignaciones en 0
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 3 Hacer
            matrizAsignacion[i, j] <- 0
        FinPara
    FinPara
    
    // 3. INTERACCIÓN CON EL USUARIO (Carga de capacidades y demandas)
    Escribir "=== SISTEMA DE OPTIMIZACIÓN DE TRANSPORTE Y RECURSOS ==="
    Escribir "Ingrese la capacidad disponible para cada Centro:"
    Para i <- 1 Hasta 3 Hacer
        Escribir "- ", nombresOrigenes[i], ":"
        Leer capacidadOrigen[i]
    FinPara
    
    Escribir ""
    Escribir "Ingrese la demanda requerida por cada Punto de Venta:"
    Para j <- 1 Hasta 3 Hacer
        Escribir "- ", nombresDestinos[j], ":"
        Leer demandaDestino[j]
    FinPara
    
    // 4. PROCESAMIENTO MATEMÁTICO (Heurística de Costo Mínimo)
    costoTotal <- 0
    origenesAgotados <- 0
    destinosSatisfechos <- 0
    
    // El bucle corre hasta satisfacer las demandas o agotar capacidades
    Mientras origenesAgotados < 3 Y destinosSatisfechos < 3 Hacer
        menorCosto <- 999999 // Buscamos el costo más barato disponible
        filaElegida <- -1
        colElegida <- -1
        
        // Buscar la ruta más barata que tenga stock y demanda pendiente
        Para i <- 1 Hasta 3 Hacer
            Si capacidadOrigen[i] > 0 Entonces
                Para j <- 1 Hasta 3 Hacer
                    Si demandaDestino[j] > 0 Entonces
                        Si matrizCostos[i, j] < menorCosto Entonces
                            menorCosto <- matrizCostos[i, j]
                            filaElegida <- i
                            colElegida <- j
                        FinSi
                    FinSi
                FinPara
            FinSi
        FinPara
        
        // Si encontramos una combinación óptima, asignamos recursos
        Si filaElegida <> -1 Y colElegida <> -1 Entonces
            // La asignación es el mínimo entre lo que tengo y lo que me piden
            Si capacidadOrigen[filaElegida] < demandaDestino[colElegida] Entonces
                asignacion <- capacidadOrigen[filaElegida]
            Sino
                asignacion <- demandaDestino[colElegida]
            FinSi
            
            // Impactar los datos en el modelo
            matrizAsignacion[filaElegida, colElegida] <- asignacion
            costoTotal <- costoTotal + (asignacion * menorCosto)
            
            // Restar stock del origen y demanda del destino
            capacidadOrigen[filaElegida] <- capacidadOrigen[filaElegida] - asignacion
            demandaDestino[colElegida] <- demandaDestino[colElegida] - asignacion
            
            // Chequear si se agotaron
            Si capacidadOrigen[filaElegida] == 0 Entonces
                origenesAgotados <- origenesAgotados + 1
            FinSi
            Si demandaDestino[colElegida] == 0 Entonces
                destinosSatisfechos <- destinosSatisfechos + 1
            FinSi
        Sino
            // Romper bucle si no hay rutas viables
            origenesAgotados <- 3 
        FinSi
    FinMientras
    
    // 5. PRESENTACIÓN DEL INFORME CON LOS RESULTADOS CALCULADOS
    Escribir ""
    Escribir "========================================================"
    Escribir "   INFORME DE ASIGNACIÓN ÓPTIMA DE TRANSPORTE"
    Escribir "========================================================"
    
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 3 Hacer
            Si matrizAsignacion[i, j] > 0 Entonces
                Escribir "Enviar ", matrizAsignacion[i, j], " unidades desde [", nombresOrigenes[i], "] hacia [", nombresDestinos[j], "]"
                Escribir "   -> Costo de este envio: $", (matrizAsignacion[i, j] * matrizCostos[i, j])
            FinSi
        FinPara
    FinPara
    
    Escribir "--------------------------------------------------------"
    Escribir " COSTO TOTAL MÍNIMO DE OPERACIÓN LOGÍSTICA: $", costoTotal
    Escribir "========================================================"
FinAlgoritmo