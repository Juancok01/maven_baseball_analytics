create or replace view `maven-practice.maven_final_project.stg_salarios` as
select trim(playerid) as id_jugador, cast(yearid as int64) as anio,
    trim(lgid) as id_liga, trim(teamid) as id_equipo, cast(salary as numeric) as salario
from `maven-practice.maven_final_project.salaries`;