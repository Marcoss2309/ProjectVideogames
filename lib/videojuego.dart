class Videojuego {
  final String nombre;
  final String descripcionCorta;
  final String descripcionLarga;
  final String imagenUrl;
  final String categoria;
  final String desarrollador;
  final String lanzamiento;
  final double puntuacion;

  Videojuego({
    required this.nombre,
    required this.descripcionCorta,
    required this.descripcionLarga,
    required this.imagenUrl,
    required this.categoria,
    required this.desarrollador,
    required this.lanzamiento,
    required this.puntuacion,
  });
}

final List<Videojuego> bibliotecaGlobal = [
  //SANDBOX
  Videojuego(
    nombre: 'Minecraft',
    descripcionCorta: 'Construye y explora mundos infinitos.',
    descripcionLarga: 'Un juego de mundo abierto donde la única limitación es tu imaginación. Recolecta recursos, fabrica herramientas y construye desde chozas simples hasta castillos majestuosos.',
    imagenUrl: 'assets/images/minecraft.jpg',
    categoria: 'Sandbox (mundo abierto)',
    desarrollador: 'Mojang Studios',
    lanzamiento: '2011',
    puntuacion: 4.8,
  ),
  Videojuego(
    nombre: 'GTA V',
    descripcionCorta: 'Vive la vida criminal en Los Santos.',
    descripcionLarga: 'Sigue las vidas de tres criminales muy diferentes mientras lo arriesgan todo en una serie de audaces y peligrosos atracos en la ciudad de Los Santos.',
    imagenUrl: 'assets/images/gtav.jpg',
    categoria: 'Sandbox (mundo abierto)',
    desarrollador: 'Rockstar North',
    lanzamiento: '2013',
    puntuacion: 4.9,
  ),

  //SHOOTERS
  Videojuego(
    nombre: 'Call of Duty',
    descripcionCorta: 'Combate intenso en diversos escenarios bélicos.',
    descripcionLarga: 'La franquicia definitiva de disparos en primera persona. Ofrece campañas cinematográficas y un modo multijugador competitivo que ha definido el género.',
    imagenUrl: 'assets/images/codbop.jpg',
    categoria: 'Shooters (FPS y TPS)',
    desarrollador: 'Activision',
    lanzamiento: '2020',
    puntuacion: 4.5,
  ),
  Videojuego(
    nombre: 'Valorant',
    descripcionCorta: 'Shooter táctico de 5 vs 5 con habilidades.',
    descripcionLarga: 'Un shooter táctico basado en personajes donde el manejo de armas de precisión se encuentra con habilidades únicas de agentes.',
    imagenUrl: 'assets/images/valo.jpg',
    categoria: 'Shooters (FPS y TPS)',
    desarrollador: 'Riot Games',
    lanzamiento: '2020',
    puntuacion: 4.6,
  ),

  //MOBA
  Videojuego(
    nombre: 'League of Legends',
    descripcionCorta: 'Estrategia y acción por equipos de Riot Games.',
    descripcionLarga: 'Enfréntate en el campo de batalla más popular del mundo. Dos equipos de cinco poderosos campeones compiten para destruir la base del otro.',
    imagenUrl: 'assets/images/lol.jpg',
    categoria: 'Arena de batalla multijugador en línea (MOBA)',
    desarrollador: 'Riot Games',
    lanzamiento: '2009',
    puntuacion: 4.4,
  ),
  Videojuego(
    nombre: 'Dota 2',
    descripcionCorta: 'El MOBA más complejo y profundo de Valve.',
    descripcionLarga: 'Millones de jugadores en todo el mundo entran en batalla como uno de los más de cien héroes de Dota para destruir el ancestro enemigo.',
    imagenUrl: 'assets/images/dota.jpg',
    categoria: 'Arena de batalla multijugador en línea (MOBA)',
    desarrollador: 'Valve',
    lanzamiento: '2013',
    puntuacion: 4.3,
  ),

  //RPG
  Videojuego(
    nombre: 'Elden Ring',
    descripcionCorta: 'Aventura épica en un mundo de fantasía oscura.',
    descripcionLarga: 'Levántate, Sinluz, y déjate guiar por la gracia para esgrimir el poder del Círculo de Elden en este desafiante RPG de acción.',
    imagenUrl: 'assets/images/elden.jpg',
    categoria: 'Juegos de rol (RPG, ARPG y más)',
    desarrollador: 'FromSoftware',
    lanzamiento: '2022',
    puntuacion: 4.9,
  ),
  Videojuego(
    nombre: 'The Witcher 3',
    descripcionCorta: 'Caza monstruos en un mundo abierto masivo.',
    descripcionLarga: 'Te conviertes en Geralt de Rivia, un cazador de monstruos a sueldo. Tu misión es encontrar a la niña de la profecía en un mundo devastado.',
    imagenUrl: 'assets/images/twitch.jpg',
    categoria: 'Juegos de rol (RPG, ARPG y más)',
    desarrollador: 'CD Projekt Red',
    lanzamiento: '2015',
    puntuacion: 4.9,
  ),

  //DEPORTES
  Videojuego(
    nombre: 'FC 24',
    descripcionCorta: 'El simulador de fútbol más realista del mundo.',
    descripcionLarga: 'Experimenta la autenticidad del fútbol mundial con tecnología que captura el movimiento real de los jugadores y equipos con licencia oficial.',
    imagenUrl: 'assets/images/fifa.jpg',
    categoria: 'Simulación y deportes',
    desarrollador: 'EA Sports',
    lanzamiento: '2023',
    puntuacion: 4.2,
  ),
  Videojuego(
    nombre: 'NBA 2K24',
    descripcionCorta: 'Siente la emoción del baloncesto profesional.',
    descripcionLarga: 'Domina la cancha con movimientos realistas, física mejorada y modos de juego para vivir la carrera de una superestrella de la NBA.',
    imagenUrl: 'assets/images/nba.jpg',
    categoria: 'Simulación y deportes',
    desarrollador: 'Visual Concepts',
    lanzamiento: '2023',
    puntuacion: 4.0,
  ),

  //ACCIÓN Y AVENTURA 
  Videojuego(
    nombre: 'God of War Ragnarök',
    descripcionCorta: 'Kratos y Atreus enfrentan el fin de los tiempos.',
    descripcionLarga: 'Embárcate en un viaje épico y emotivo mientras Kratos y Atreus luchan por aferrarse y soltar a través de los nueve reinos nórdicos.',
    imagenUrl: 'assets/images/gow.jpg',
    categoria: 'Acción-aventura',
    desarrollador: 'Santa Monica Studio',
    lanzamiento: '2022',
    puntuacion: 4.9,
  ),
  Videojuego(
    nombre: 'Red Dead Redemption 2',
    descripcionCorta: 'Una epopeya forajida en el salvaje oeste.',
    descripcionLarga: 'Sigue la historia de Arthur Morgan y la banda de Van der Linde mientras huyen de la ley en un mundo que ya no los quiere.',
    imagenUrl: 'assets/images/rdr2.jpg',
    categoria: 'Acción-aventura',
    desarrollador: 'Rockstar Games',
    lanzamiento: '2018',
    puntuacion: 5.0,
  ),

  // PLATAFORMAS 
  Videojuego(
    nombre: 'Super Mario Odyssey',
    descripcionCorta: 'Viaja por mundos increíbles rescatando a Peach.',
    descripcionLarga: 'Acompaña a Mario y Cappy en una aventura en 3D alrededor del mundo usando nuevas habilidades para salvar a la princesa de Bowser.',
    imagenUrl: 'assets/images/mario.jpg',
    categoria: 'Plataformas',
    desarrollador: 'Nintendo',
    lanzamiento: '2017',
    puntuacion: 4.8,
  ),
  Videojuego(
    nombre: 'Hollow Knight',
    descripcionCorta: 'Explora un reino de insectos y héroes.',
    descripcionLarga: 'Un metroidvania desafiante en 2D donde exploras cavernas y luchas contra criaturas en el antiguo reino de Hallownest.',
    imagenUrl: 'assets/images/hollow.jpg', 
    categoria: 'Plataformas',
    desarrollador: 'Team Cherry',
    lanzamiento: '2017',
    puntuacion: 4.9,
  ),

  // TERROR 
  Videojuego(
    nombre: 'Resident Evil 2',
    descripcionCorta: 'Sobrevive al terror en Raccoon City.',
    descripcionLarga: 'Una pesadilla de supervivencia tras un brote viral. Un clásico del terror con gráficos fotorrealistas y cámara al hombro.',
    imagenUrl: 'assets/images/re2.jpg',
    categoria: 'Supervivencia y terror',
    desarrollador: 'Capcom',
    lanzamiento: '2019',
    puntuacion: 4.7,
  ),
  Videojuego(
    nombre: 'Outlast',
    descripcionCorta: 'Sobrevive al terror en el asilo Mount Massive.',
    descripcionLarga: 'Investiga un hospital psiquiátrico remoto. Tu única arma es una cámara; tendrás que esconderte para sobrevivir a los horrores que allí habitan.',
    imagenUrl: 'assets/images/outlast.jpg', 
    categoria: 'Supervivencia y terror',
    desarrollador: 'Red Barrels',
    lanzamiento: '2013',
    puntuacion: 4.6,
  ),
];