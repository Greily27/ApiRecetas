🍽️ PROYECTO GESTIÓN DE RECETAS – API + Frontend

Este proyecto es desarrollado con Java Web en NetBeans en la realización del proyecto y consumir api este nos permite consultar, crear, actualizar y eliminar recetas de cocina, también nos permite agregar una calificación y una pequeña receta o notas personales al guardar la receta en su recetario personal utilizando una API propia desarrollada en Java (Servlets + DAO + MySQL).  
Además, el sistema integra una API pública externa para obtener recetas del mundo real y complementar la base de datos local.

DESCRIPCIÓN DEL PROYECTO

El sistema está diseñado para gestionar recetas de cocina mediante una arquitectura cliente-servidor:

BACKEND (API REST en Java Servlets)**
- Proporciona endpoints para:
  - Crear recetas (`create`)
  - Actualizar recetas (`update`)
  - Eliminar recetas (`delete`)
  - Consultar recetas
- Utiliza patrón DAO para comunicación con la base de datos.
- Manejo completo de JSON mediante Gson.
- Conexión a MySQL a través de un pool de conexión.
- Adaptadores personalizados para `LocalDate` y `LocalDateTime`.

FRONTEND
- Interfaz que permite:
  - Buscar recetas por letra, nombre o categoría.
  - Ver detalles.
  - Ver, Crear, editar y eliminar recetas manualmente.
- También se conecta a una API externa para mostrar recetas adicionales.


API PÚBLICA UTILIZADA

El proyecto consume datos de la API pública:

TheMealDB – API de Recetas
https://www.themealdb.com/api.php

Se utiliza para:
- Buscar recetas por nombre.
- Buscar recetas por Letra.
- Buscar recetas por Área.
- Obtener recetas aleatorias.
- Extraer ingredientes, instrucciones e imágenes.
- Importar información a la base de datos local.

Ejemplos de endpoints empleados:

Función --> Endpoint 

- Buscar receta por nombre --> `https://www.themealdb.com/api/json/v1/1/search.php?s=`
- Obtener receta por ID --> `https://www.themealdb.com/api/json/v1/1/lookup.php?i=` 
- Receta aleatoria --> `https://www.themealdb.com/api/json/v1/1/random.php` 

La API pública ayuda a complementar el contenido del sistema con miles de recetas globales.

INSTRUCCIONES DE INSTALACIÓN 

Sigue estos pasos para instalar y ejecutar el proyecto en tu entorno local.

Dentro del git en la opción code debe desplegar la opción y darle click a la opción (Download ZIP)
Después de que este sea descargado diríjase al entorno de desarrollo NetBeans IDE una vez abierto en la parte superior a la izquierda en la barra de opciones haga los siguientes pasos:

* File
* Open Project
* Seleccione el archivo que descargo del repositorio GitHub (***IMPORTANTE**** DEBE DESCOMPRIMIR O EXTRAER LA CARPETA PARA PODER HACER EL PASO MENCIONADO "Seleccionar carpeta de proyecto")
* Debe Verificar que sea la carpeta que contenga los archivos ya que al extraer la carpeta original queda dentro de otra carpeta con el mismo nombre.
*De click en Openproject 
* Una vez realizado y cargado el proyecto vamos a proceder con la base de datos en este caso se uso XAMPP


INTRUCCIONES XAMPP 

* OPCIÓN 1:Para XAMPP debe dar click en los dos primeros modelos los cuales son Apache, MySQL (***IMPORTANTE***) debe verificar los puertos ya que dentro de el proyecto esta con el puerto 3308 y XAMPP por defecto usa el puerto 3306 para hacer este cambio en la parte de confing de los modelos Apache y MySQL y cambiamos los puertos si lo desea dejar en 3308.

* OPCION 2: Para XAMPP si desea manejar el puerto que esta por defecto diríjase a la carpeta del proyecto en el entorno de Desarrollo NetBeans en el paquete sena.adso.util. Se encuentra una clase llamada DatabaseConnection desde allí encontrara el puerto de la base de datos  y cámbielo a 3306


ENDOPINS - PRUEBAS POSTMAN

* Para obtener todas las recetas = http://localhost:8080/ApiRecetas/recipe?action=getAll
* Para obtener receta por ID = http://localhost:8080/ApiRecetas/recipe?action=getById&id=2
* Para crear una receta =
{
  "action": "create",
  "codigoRegistro": "",
  "mealId": "MEAL200",
  "nombreReceta": "Ensalada César",
  "categoria": "Ensalada",
  "area": "Internacional",
  "instrucciones": "Mezclar lechuga, pollo, crutones y aderezo César.",
  "ingredientes": "Lechuga, pollo, crutones, queso parmesano, aderezo",
  "medidas": "1 unidad, 150g, 50g, 40g",
  "imagenUrl": "https://example.com/ensalada.jpg",
  "videoUrl": "https://youtube.com/ensalada",
  "nombreCocinero": "Carolina Martínez",
  "emailCocinero": "carolina@example.com",
  "dificultad": "Fácil",
  "tiempoPreparacion": 15,
  "porciones": 2,
  "calificacion": 4,
  "notas": "Agregar limón para más sabor",
  "preparado": "no",
  "fechaPreparacion": "2025-03-05"
}

* Para actualizar/editar una receta IMPORTANTE DEBE DIGITAR EL ID DE LA RECETA QUE DESEA EDITAR

{
  "action": "update",
  "id": 15,
  "codigoRegistro": "REC-1234ABCD",
  "mealId": "MEAL500",
  "nombreReceta": "Pasta Alfredo Cremosa",
  "categoria": "Cena",
  "area": "Italiana",
  "instrucciones": "Cocinar pasta, preparar salsa cremosa y mezclar.",
  "ingredientes": "Pasta, crema, mantequilla, parmesano rallado, sal",
  "medidas": "250g, 200ml, 30g, 50g",
  "imagenUrl": "https://example.com/pasta_actualizada.jpg",
  "videoUrl": "https://youtube.com/nuevo_video",
  "nombreCocinero": "Daniel Gómez",
  "emailCocinero": "daniel@example.com",
  "dificultad": "Media",
  "tiempoPreparacion": 25,
  "porciones": 3,
  "calificacion": 5,
  "notas": "Queda mejor con parmesano fresco",
  "preparado": "si",
  "fechaPreparacion": "2025-02-10"
}

*Para eliminar una receta = IMPORTANTE: DEBE DIGITAR EL ID DE LA RECETA QUE DESEA ELIMINAR Y VALIDAR QUE ESTE ID EXISTA
{
  "action": "delete",
  "id": 12
}
