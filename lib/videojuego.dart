class Videojuego {
  final String nombre;
  final String descripcion;
  final String imagenUrl;
  final String categoria;

  Videojuego({
    required this.nombre,
    required this.descripcion,
    required this.imagenUrl,
    required this.categoria,
  });
}

final List<Videojuego> bibliotecaGlobal = [
  Videojuego(
    nombre: 'Minecraft',
    descripcion: 'Construye y explora mundos infinitos.',
    imagenUrl: 'assets/images/maincraft.png',
    categoria: 'Sandbox (mundo abierto)',
  ),
  Videojuego(
    nombre: 'GTA V',
    descripcion: 'Vive la vida criminal en Los Santos.',
    imagenUrl: 'assets/images/gtav.jpg',
    categoria: 'Sandbox (mundo abierto)',
  ),
  Videojuego(
    nombre: 'Call of Duty',
    descripcion: 'Combate intenso en diversos escenarios bélicos.',
    imagenUrl: 'assets/images/COD.jpg',
    categoria: 'Shooters (FPS y TPS)',
  ),
  Videojuego(
    nombre: 'Valorant',
    descripcion: 'Shooter táctico de 5 vs 5 con habilidades.',
    imagenUrl: 'assets/images/valorant.jpg',
    categoria: 'Shooters (FPS y TPS)',
  ),
  Videojuego(
    nombre: 'League of Legends',
    descripcion: 'Estrategia y acción por equipos de Riot Games.',
    imagenUrl: 'assets/images/lol.jpg',
    categoria: 'Arena de batalla multijugador en línea (MOBA)',
  ),
  Videojuego(
    nombre: 'Dota 2',
    descripcion: 'El MOBA más complejo y profundo de Valve.',
    imagenUrl: 'assets/images/dota2.jpg',
    categoria: 'Arena de batalla multijugador en línea (MOBA)',
  ),
  Videojuego(
    nombre: 'Elden Ring',
    descripcion: 'Aventura épica en un mundo de fantasía oscura.',
    imagenUrl: 'assets/images/elden.jpg',
    categoria: 'Juegos de rol (RPG, ARPG y más)',
  ),
  Videojuego(
    nombre: 'The Witcher 3',
    descripcion: 'Caza monstruos en un mundo abierto masivo.',
    imagenUrl: 'assets/images/witcher.jpg',
    categoria: 'Juegos de rol (RPG, ARPG y más)',
  ),
  Videojuego(
    nombre: 'FIFA 24',
    descripcion: 'El simulador de fútbol más realista del mundo.',
    imagenUrl: 'assets/images/fifa.jpg',
    categoria: 'Simulación y deportes',
  ),
  Videojuego(
    nombre: 'NBA 2K24',
    descripcion: 'Siente la emoción del baloncesto profesional.',
    imagenUrl: 'assets/images/nba2k.jpg',
    categoria: 'Simulación y deportes',
  ),
  Videojuego(
    nombre: 'God of War Ragnarök',
    descripcion: 'Kratos y Atreus enfrentan el fin de los tiempos.',
    imagenUrl: 'assets/images/gow.jpg',
    categoria: 'Acción-aventura',
  ),
  Videojuego(
    nombre: 'Super Mario Odyssey',
    descripcion: 'Viaja por mundos increíbles rescatando a Peach.',
    imagenUrl: 'assets/images/mario.jpg',
    categoria: 'Plataformas',
  ),
  Videojuego(
    nombre: 'Resident Evil 4',
    descripcion: 'Sobrevive al terror en una aldea rural europea.',
    imagenUrl: 'assets/images/re4.jpg',
    categoria: 'Supervivencia y terror',
  ),
];
