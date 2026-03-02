# Demo JSP CRUD with PostgreSQL

Este proyecto es un ejemplo simple de aplicación web Java (servlet/JSP) que implementa
un CRUD de personas. Inicialmente utilizaba almacenamiento en memoria, pero ahora
se ha adaptado para persistencia en PostgreSQL.

## Configuración
1. Asegúrate de tener PostgreSQL 12+ instalado.
2. Crear la base de datos y el usuario:
   ```sql
   CREATE DATABASE demo;
   CREATE USER demo_user WITH PASSWORD 'secret';
   GRANT ALL PRIVILEGES ON DATABASE demo TO demo_user;
   ```
3. Ejecutar el script SQL `src/main/resources/schema.sql` para crear la tabla:
   ```sh
   psql -U demo_user -d demo -f src/main/resources/schema.sql
   ```
4. Modificar los parámetros de conexión en `src/main/webapp/WEB-INF/web.xml` si
   usas credenciales distintas:
   ```xml
   <context-param>
     <param-name>jdbcUrl</param-name>
     <param-value>jdbc:postgresql://localhost:5432/demo</param-value>
   </context-param>
   <context-param>
     <param-name>jdbcUser</param-name>
     <param-value>demo_user</param-value>
   </context-param>
   <context-param>
     <param-name>jdbcPassword</param-name>
     <param-value>secret</param-value>
   </context-param>
   ```

## Construir y desplegar
```bash
mvn package
# despliega target/demo.war en tu contenedor (Tomcat, Jetty, etc.)
```

## Uso
Visita `http://localhost:8080/demo/` y ve a "Gestión de Personas". Puedes crear,
listar, editar y eliminar personas. Los datos se guardan en PostgreSQL.

---
Esta versión utiliza `PersonDAO` con JDBC puro y `DBUtil` para manejar la conexión.
`AppConfig` inicializa los parámetros al arrancar la aplicación.
