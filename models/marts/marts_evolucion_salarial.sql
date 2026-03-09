with universe as (
select  msj.nombre_completo, mst.anio, mst.id_equipo, mst.salario,
    lag(mst.salario) over(partition by mst.id_jugador order by mst.anio) as salario_anterior
from `maven-practice.maven_final_project.stg_salarios` mst
    join `maven-practice.maven_final_project.stg_jugadores` msj on mst.id_jugador = msj.id_jugador
)
select un.nombre_completo, un.anio, un.id_equipo, un.salario,
    un.salario_anterior, (un.salario - un.salario_anterior) as aumento_salarial
from universe un;