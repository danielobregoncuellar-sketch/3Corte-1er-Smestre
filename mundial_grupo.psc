Algoritmo GestorGrupoMundial
	
	// ---- Declaracion de variables ----
	Definir equipos Como Caracter
	Dimension equipos[4]
	Definir puntos, pj, victorias, empates, derrotas, gf, gc Como Entero
	Dimension puntos[4], pj[4], victorias[4], empates[4], derrotas[4], gf[4], gc[4]
	Definir i, opcion, goles1, goles2, idx1, idx2, dif Como Entero
	Definir e1, e2 Como Caracter
	Definir encontrado1, encontrado2 Como Logico
	
	// ---- Inicializar equipos ----
	Escribir "======================================================"
	Escribir "   BIENVENIDO AL GESTOR DE GRUPO - MUNDIAL"
	Escribir "======================================================"
	Escribir ""
	Escribir "Ingresa los nombres de los 4 equipos del grupo:"
	
	Para i <- 1 Hasta 4 Hacer
		Escribir "  Equipo ", i, ": "
		Leer equipos[i]
		puntos[i]    <- 0
		pj[i]        <- 0
		victorias[i] <- 0
		empates[i]   <- 0
		derrotas[i]  <- 0
		gf[i]        <- 0
		gc[i]        <- 0
	FinPara
	
	Escribir ""
	Escribir "Grupo creado con: ", equipos[1], ", ", equipos[2], ", ", equipos[3], ", ", equipos[4]
	
	// ---- Menu principal ----
	Repetir
		
		Escribir ""
		Escribir "Que quieres hacer?"
		Escribir "  1. Registrar un partido"
		Escribir "  2. Ver tabla de posiciones"
		Escribir "  3. Salir"
		Escribir ""
		Leer opcion
		
		// ---- Opcion 1: Registrar partido ----
		Si opcion = 1 Entonces
			
			Escribir "--- Registrar nuevo partido ---"
			Escribir "Equipos disponibles: ", equipos[1], " | ", equipos[2], " | ", equipos[3], " | ", equipos[4]
			
			Escribir "Nombre del primer equipo: "
			Leer e1
			Escribir "Goles de ", e1, ": "
			Leer goles1
			Escribir "Nombre del segundo equipo: "
			Leer e2
			Escribir "Goles de ", e2, ": "
			Leer goles2
			
			// Buscar indices de los equipos
			idx1 <- 0
			idx2 <- 0
			Para i <- 1 Hasta 4 Hacer
				Si equipos[i] = e1 Entonces
					idx1 <- i
				FinSi
				Si equipos[i] = e2 Entonces
					idx2 <- i
				FinSi
			FinPara
			
			Si idx1 = 0 O idx2 = 0 Entonces
				Escribir "Uno de los equipos no existe en el grupo."
			SiNo
				// Actualizar partidos jugados y goles
				pj[idx1] <- pj[idx1] + 1
				pj[idx2] <- pj[idx2] + 1
				gf[idx1] <- gf[idx1] + goles1
				gc[idx1] <- gc[idx1] + goles2
				gf[idx2] <- gf[idx2] + goles2
				gc[idx2] <- gc[idx2] + goles1
				
				// Determinar resultado
				Si goles1 > goles2 Entonces
					victorias[idx1] <- victorias[idx1] + 1
					puntos[idx1]    <- puntos[idx1] + 3
					derrotas[idx2]  <- derrotas[idx2] + 1
					Escribir "Victoria de ", e1, " (", goles1, "-", goles2, ")"
				SiNo
					Si goles2 > goles1 Entonces
						victorias[idx2] <- victorias[idx2] + 1
						puntos[idx2]    <- puntos[idx2] + 3
						derrotas[idx1]  <- derrotas[idx1] + 1
						Escribir "Victoria de ", e2, " (", goles2, "-", goles1, ")"
					SiNo
						empates[idx1] <- empates[idx1] + 1
						puntos[idx1]  <- puntos[idx1] + 1
						empates[idx2] <- empates[idx2] + 1
						puntos[idx2]  <- puntos[idx2] + 1
						Escribir "Empate entre ", e1, " y ", e2, " (", goles1, "-", goles2, ")"
					FinSi
				FinSi
			FinSi
		FinSi
		
		// ---- Opcion 2: Mostrar tabla ----
		Si opcion = 2 Entonces
			
			Escribir "======================================================"
			Escribir "           TABLA DE POSICIONES"
			Escribir "======================================================"
			Escribir "Pos | Equipo         | PJ | G  | E  | P  | GF | GC | DG | PTS"
			Escribir "------------------------------------------------------"
			
			// Ordenar por puntos (burbuja simple)
			Definir tempNombre Como Caracter
			Definir tempInt Como Entero
			Para i <- 1 Hasta 3 Hacer
				Definir j Como Entero
				Para j <- 1 Hasta 4 - i Hacer
					Si puntos[j] < puntos[j+1] Entonces
						// Intercambiar nombres
						tempNombre  <- equipos[j]
						equipos[j]  <- equipos[j+1]
						equipos[j+1] <- tempNombre
						// Intercambiar puntos
						tempInt    <- puntos[j]
						puntos[j]  <- puntos[j+1]
						puntos[j+1] <- tempInt
						// Intercambiar pj
						tempInt <- pj[j]
						pj[j]   <- pj[j+1]
						pj[j+1] <- tempInt
						// Intercambiar victorias
						tempInt        <- victorias[j]
						victorias[j]   <- victorias[j+1]
						victorias[j+1] <- tempInt
						// Intercambiar empates
						tempInt      <- empates[j]
						empates[j]   <- empates[j+1]
						empates[j+1] <- tempInt
						// Intercambiar derrotas
						tempInt       <- derrotas[j]
						derrotas[j]   <- derrotas[j+1]
						derrotas[j+1] <- tempInt
						// Intercambiar gf
						tempInt  <- gf[j]
						gf[j]    <- gf[j+1]
						gf[j+1]  <- tempInt
						// Intercambiar gc
						tempInt  <- gc[j]
						gc[j]    <- gc[j+1]
						gc[j+1]  <- tempInt
					FinSi
				FinPara
			FinPara
			
			// Mostrar tabla ordenada
			Para i <- 1 Hasta 4 Hacer
				dif <- gf[i] - gc[i]
				Escribir i, "   | ", equipos[i], " | ", pj[i], "  | ", victorias[i], "  | ", empates[i], "  | ", derrotas[i], "  | ", gf[i], "  | ", gc[i], "  | ", dif, "  | ", puntos[i]
			FinPara
			
			Escribir "======================================================"
			
		FinSi
		
	Hasta Que opcion = 3
	
	Escribir ""
	Escribir "Hasta la proxima!"
	
FinAlgoritmo
