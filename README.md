# Blog App – Base de Datos Relacional en PostgreSQL

Este proyecto consiste en el diseño y construcción de una base de datos para una aplicación tipo blog. Utiliza PostgreSQL y modela las relaciones entre usuarios, publicaciones y likes mediante una estructura relacional clara y funcional.

## 📁 Estructura del modelo

- **usuarios**: almacena la información de cada usuario.
- **posts**: contiene las publicaciones creadas por los usuarios.
- **likes**: tabla pivote que registra qué usuarios han dado "me gusta" a qué publicaciones.

Relaciones:
- Un usuario puede crear varios posts.
- Un usuario puede dar like a varios posts.
- Un post puede recibir likes de varios usuarios.

## 🛠️ Script SQL

Incluye:

- Creación de la base de datos `blog_app`
- Definición de tablas con claves primarias `SERIAL` y claves foráneas
- Inserción de datos de prueba (usuarios, posts y likes)
- Consultas JOIN para visualizar relaciones entre tablas

## 🔍 Consultas destacadas

- Mostrar todos los posts con información del autor
- Mostrar todos los posts con los usuarios que les dieron like

## 🧩 Visualización del modelo

Puedes visualizar el esquema en [dbdiagram.io](https://dbdiagram.io/d/68f4492f2e68d21b4124ed4f) usando el siguiente código DBML:

```dbml
Table usuarios {
  id serial [pk]
  first_name varchar
  last_name varchar
  email varchar [unique]
}

Table posts {
  id serial [pk]
  user_id int [ref: > usuarios.id]
  title varchar
  text text
}

Table likes {
  id serial [pk]
  user_id int [ref: > usuarios.id]
  post_id int [ref: > posts.id]
}
