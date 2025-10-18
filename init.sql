CREATE TABLE "Usuario" (
  "Usu_id" uuid PRIMARY KEY,
  "Usu_email" varchar(100) UNIQUE NOT NULL,
  "Usu_password" varchar(255) NOT NULL,
  "Usu_fullName" varchar(100),
  "Rol_id" int NOT NULL,
  "Usu_preferencias" jsonb,
  "Usu_fechaCreacion" timestamp DEFAULT (now()),
  "Usu_fechaActualizacion" timestamp DEFAULT (now())
);

CREATE TABLE "Mascota" (
  "Masc_id" uuid PRIMARY KEY,
  "Usu_id" uuid NOT NULL,
  "Masc_nombre" varchar(50) NOT NULL,
  "Masc_especie" varchar(50) NOT NULL,
  "Masc_raza" varchar(50),
  "Masc_edad" int,
  "Masc_notas" text
);

CREATE TABLE "Direccion" (
  "Dir_id" uuid PRIMARY KEY,
  "Usu_id" uuid NOT NULL,
  "Dir_etiqueta" varchar(50),
  "Dir_linea1" varchar(100) NOT NULL,
  "Dir_ciudad" varchar(50),
  "Dir_pais" varchar(50),
  "Dir_coordenadas" jsonb
);

CREATE TABLE "Notificacion" (
  "Not_id" uuid PRIMARY KEY,
  "Usu_id" uuid NOT NULL,
  "Not_titulo" varchar(100) NOT NULL,
  "Not_mensaje" text NOT NULL,
  "Not_tipo" varchar(50),
  "Not_fecha" timestamp DEFAULT (now()),
  "Not_leida" boolean DEFAULT false
);

CREATE TABLE "MetodoPago" (
  "Met_id" uuid PRIMARY KEY,
  "Usu_id" uuid NOT NULL,
  "Met_tipo" varchar(50) NOT NULL,
  "Met_detalle" jsonb,
  "Met_predeterminado" boolean DEFAULT false,
  "Met_fechaCreacion" timestamp DEFAULT (now())
);

CREATE TABLE "Rol" (
  "Rol_id" serial PRIMARY KEY,
  "Rol_nombre" varchar(50) UNIQUE NOT NULL,
  "Rol_descripcion" varchar(150)
);

ALTER TABLE "Usuario" ADD FOREIGN KEY ("Rol_id") REFERENCES "Rol" ("Rol_id");

ALTER TABLE "Mascota" ADD FOREIGN KEY ("Usu_id") REFERENCES "Usuario" ("Usu_id");

ALTER TABLE "Direccion" ADD FOREIGN KEY ("Usu_id") REFERENCES "Usuario" ("Usu_id");

ALTER TABLE "Notificacion" ADD FOREIGN KEY ("Usu_id") REFERENCES "Usuario" ("Usu_id");

ALTER TABLE "MetodoPago" ADD FOREIGN KEY ("Usu_id") REFERENCES "Usuario" ("Usu_id");
