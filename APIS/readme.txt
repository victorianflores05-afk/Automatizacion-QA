AUTOMATIZACIÓN DE PRUEBAS API REST - PETSTORE
=============================================

1. DESCRIPCIÓN

Proyecto de automatización de pruebas de servicios REST
utilizando Karate Framework sobre la API Swagger PetStore.

2. HERRAMIENTAS UTILIZADAS

- Karate Framework 2.1.5
- Java JDK 24
- Visual Studio Code
- Swagger PetStore

3. REQUISITOS

- Java 21 o superior.
- Conexión a Internet.
- Windows con PowerShell y curl.

4. CASOS DE PRUEBA

CP01 - Crear una mascota mediante POST.
CP02 - Consultar una mascota por ID mediante GET.
CP03 - Actualizar nombre y estado mediante PUT.
CP04 - Consultar una mascota por estado mediante GET.

5. INSTRUCCIONES DE EJECUCIÓN

- Descargar o clonar el repositorio.
- Descomprimir el proyecto si se descargó en ZIP.
- Abrir la carpeta del proyecto.
- Abrir una terminal de PowerShell.
- Verificar la instalación de Java ejecutando:

  java -version

- Ejecutar las pruebas mediante:

  .\ejecutar.cmd

- Esperar a que finalice la ejecución.

El script descarga Karate automáticamente si es necesario.

6. VISUALIZACIÓN DE REPORTES

Abrir el siguiente archivo en un navegador:

target/karate-reports/karate-summary.html

7. DOCUMENTACIÓN DE LA API

https://petstore.swagger.io/