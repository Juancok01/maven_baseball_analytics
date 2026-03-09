create or replace view `maven-practice.maven_final_project.stg_jugadores` as
select trim(playerid) as id_jugador, trim(namefirst) as nombre, trim(namelast) as apellido,
    concat(trim(namefirst), ' ', trim(namelast)) as nombre_completo,
    trim(namegiven) as nombre_dado, weight as peso_libras, height as altura_pulgadas,
    trim(bats) as mano_bateo, trim(throws) as mano_lanzamiento,
    safe.date(birthyear, birthmonth, birthday) as fecha_nacimiento,
    trim(birthcountry) as pais_nacimiento, trim(birthstate) as estado_nacimiento,
    trim(birthcity) as ciudad_nacimiento, safe.date(deathyear, deathmonth, deathday) as fecha_fallecimiento,
    safe_cast(debut as date) as fecha_debut, safe_cast(finalgame as date) as fecha_ultimo_juego
from `maven-practice.maven_final_project.players`;