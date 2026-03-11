# ⚽ Soccer League Database

Este repositorio contiene el esquema físico y los datos de prueba de una base de datos relacional diseñada para gestionar una liga de fútbol ("Liga de Tangamandapio"). El proyecto demuestra el uso práctico de llaves foráneas, restricciones de integridad y estructuración de datos en un entorno deportivo.

## 📌 Propósito del Proyecto
El objetivo es modelar la información central de un torneo de fútbol. El sistema permite administrar los equipos participantes, registrar a los jugadores y entrenadores asociados a cada club, y llevar un control del calendario y resultados de los partidos.

## 🛠️ Tecnologías Utilizadas
* **Gestor de Base de Datos:** MariaDB / MySQL
* **Lenguaje:** SQL (DDL y DML)

## Estructura de la Base de Datos
El esquema está centralizado en la entidad `equipo`, a partir de la cual se desprenden las siguientes relaciones:

* **Equipo:** Entidad principal que almacena los datos del club y su estadio.
* **Jugador:** Relacionado a un equipo (Muchos a Uno). Incluye datos como posición y nacionalidad.
* **Entrenador:** Relacionado a un equipo (Uno a Uno / Muchos a Uno).
* **Partidos:** Tabla transaccional que relaciona a dos equipos por encuentro (`ID_equipo_local` e `ID_equipo_visitante`), registrando fecha, hora, estadio y resultado.

