% --- Hechos: Personajes ---
personaje(iron_man).
personaje(captain_america).
personaje(thor).
personaje(hulk).
personaje(black_widow).
personaje(hawkeye).
personaje(loki).
personaje(nick_fury).
personaje(ultron).
personaje(scarlet_witch).
personaje(quicksilver).
personaje(vision).

% --- Hechos: Peliculas ---
pelicula(avengers1).
pelicula(avengers2).

% --- Relacion: aparece_en(Personaje, Pelicula) ---

% Personajes que aparecen en Avengers 1 (The Avengers)
aparece_en(iron_man, avengers1).
aparece_en(captain_america, avengers1).
aparece_en(thor, avengers1).
aparece_en(hulk, avengers1).
aparece_en(black_widow, avengers1).
aparece_en(hawkeye, avengers1).
aparece_en(nick_fury, avengers1).
aparece_en(loki, avengers1). % Villano principal

% Personajes que aparecen en Avengers 2 (Age of Ultron)
aparece_en(iron_man, avengers2).
aparece_en(captain_america, avengers2).
aparece_en(thor, avengers2).
aparece_en(hulk, avengers2).
aparece_en(black_widow, avengers2).
aparece_en(hawkeye, avengers2).
aparece_en(nick_fury, avengers2).
aparece_en(ultron, avengers2). % Villano principal
aparece_en(scarlet_witch, avengers2).
aparece_en(quicksilver, avengers2).
aparece_en(vision, avengers2).

% --- Reglas de consulta ---

% Regla para ver quien sale en ambas peliculas
sale_en_ambas(X) :- aparece_en(X, avengers1), aparece_en(X, avengers2).

% Regla para ver personajes exclusivos de Avengers 2
solo_en_la_dos(X) :- aparece_en(X, avengers2), \+ aparece_en(X, avengers1).