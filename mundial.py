# ================================================
#   GESTOR DE GRUPO - MUNDIAL DE FÚTBOL
# ================================================

# Un diccionario guarda los datos de cada equipo.
# Cada equipo empieza con todo en cero.
def crear_equipo():
    return {
        "puntos": 0,
        "partidos_jugados": 0,
        "victorias": 0,
        "empates": 0,
        "derrotas": 0,
        "goles_favor": 0,
        "goles_contra": 0,
    }

# ------------------------------------------------
# Esta función registra el resultado de un partido
# ------------------------------------------------
def registrar_partido(tabla, equipo1, goles1, equipo2, goles2):

    # Verificamos que los dos equipos existan en la tabla
    if equipo1 not in tabla or equipo2 not in tabla:
        print("⚠️  Uno de los equipos no existe en el grupo.")
        return

    # Actualizamos partidos jugados para ambos
    tabla[equipo1]["partidos_jugados"] += 1
    tabla[equipo2]["partidos_jugados"] += 1

    # Guardamos los goles
    tabla[equipo1]["goles_favor"]  += goles1
    tabla[equipo1]["goles_contra"] += goles2
    tabla[equipo2]["goles_favor"]  += goles2
    tabla[equipo2]["goles_contra"] += goles1

    # Decidimos quién ganó
    if goles1 > goles2:           # Gana equipo 1
        tabla[equipo1]["victorias"] += 1
        tabla[equipo1]["puntos"]    += 3
        tabla[equipo2]["derrotas"]  += 1
        print(f"✅ Victoria de {equipo1} ({goles1}-{goles2})")

    elif goles2 > goles1:         # Gana equipo 2
        tabla[equipo2]["victorias"] += 1
        tabla[equipo2]["puntos"]    += 3
        tabla[equipo1]["derrotas"]  += 1
        print(f"✅ Victoria de {equipo2} ({goles2}-{goles1})")

    else:                         # Empate
        tabla[equipo1]["empates"] += 1
        tabla[equipo1]["puntos"]  += 1
        tabla[equipo2]["empates"] += 1
        tabla[equipo2]["puntos"]  += 1
        print(f"🤝 Empate entre {equipo1} y {equipo2} ({goles1}-{goles2})")

# ------------------------------------------------
# Esta función muestra la tabla de posiciones
# ------------------------------------------------
def mostrar_tabla(tabla):

    print("\n" + "=" * 65)
    print("              📊  TABLA DE POSICIONES  📊")
    print("=" * 65)

    # Encabezado de la tabla
    print(f"{'#':<4} {'Equipo':<18} {'PJ':<5} {'G':<5} {'E':<5} {'P':<5} {'GF':<5} {'GC':<5} {'DG':<6} {'PTS'}")
    print("-" * 65)

    # Ordenamos los equipos: primero por puntos, luego por diferencia de goles
    equipos_ordenados = sorted(
        tabla.items(),
        key=lambda x: (x[1]["puntos"], x[1]["goles_favor"] - x[1]["goles_contra"]),
        reverse=True   # De mayor a menor
    )

    # Mostramos cada equipo
    for posicion, (nombre, stats) in enumerate(equipos_ordenados, start=1):
        diferencia = stats["goles_favor"] - stats["goles_contra"]
        print(
            f"{posicion:<4} {nombre:<18} "
            f"{stats['partidos_jugados']:<5} "
            f"{stats['victorias']:<5} "
            f"{stats['empates']:<5} "
            f"{stats['derrotas']:<5} "
            f"{stats['goles_favor']:<5} "
            f"{stats['goles_contra']:<5} "
            f"{diferencia:<6} "
            f"{stats['puntos']}"
        )

    print("=" * 65)
    print("PJ=Partidos Jugados | G=Ganados | E=Empates | P=Perdidos")
    print("GF=Goles a Favor | GC=Goles en Contra | DG=Diferencia | PTS=Puntos\n")

# ------------------------------------------------
# Esta función pide al usuario ingresar un partido
# ------------------------------------------------
def ingresar_partido(tabla):
    print("\n--- Registrar nuevo partido ---")
    print("Equipos disponibles:", ", ".join(tabla.keys()))

    equipo1 = input("Nombre del primer equipo: ").strip()
    goles1  = int(input(f"Goles de {equipo1}: "))
    equipo2 = input("Nombre del segundo equipo: ").strip()
    goles2  = int(input(f"Goles de {equipo2}: "))

    registrar_partido(tabla, equipo1, goles1, equipo2, goles2)

# ================================================
#   PROGRAMA PRINCIPAL
# ================================================

print("=" * 65)
print("       ⚽  BIENVENIDO AL GESTOR DE GRUPO - MUNDIAL  ⚽")
print("=" * 65)

# --- Paso 1: El usuario ingresa los 4 equipos del grupo ---
print("\nIngresa los nombres de los 4 equipos del grupo:")

tabla = {}   # Aquí guardamos todos los equipos
for i in range(1, 5):
    nombre = input(f"  Equipo {i}: ").strip()
    tabla[nombre] = crear_equipo()

print(f"\n¡Grupo creado con: {', '.join(tabla.keys())}!")

# --- Paso 2: Menú principal ---
while True:
    print("\n¿Qué quieres hacer?")
    print("  1. Registrar un partido")
    print("  2. Ver tabla de posiciones")
    print("  3. Salir")

    opcion = input("\nElige una opción (1/2/3): ").strip()

    if opcion == "1":
        ingresar_partido(tabla)

    elif opcion == "2":
        mostrar_tabla(tabla)

    elif opcion == "3":
        print("\n¡Hasta la próxima! ⚽\n")
        break   # Salimos del ciclo while y el programa termina

    else:
        print("⚠️  Opción no válida, intenta de nuevo.")
