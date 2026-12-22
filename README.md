# Reto Técnico QA Automation

Repositorio que contiene la solución de dos ejercicios de
automatización de pruebas de software, utilizando Cypress
para pruebas E2E y Karate Framework para pruebas de API REST.

## 1. Automatización E2E - Cypress

Automatización del flujo de compra de dos productos en SauceDemo.

### Casos validados

- Inicio de sesión.
- Selección de dos productos.
- Validación del carrito de compras.
- Ingreso de información del comprador.
- Finalización de la compra.
- Validación del mensaje de confirmación.

### Herramientas

- Cypress
- JavaScript
- Node.js
- Google Chrome

### Documentación

- [Instrucciones de ejecución](E2E/readme.txt)
- [Hallazgos y conclusiones](E2E/conclusiones.txt)
- [Reporte de ejecución](E2E/reports/cypress-saucedemo-final.xml)
- [Capturas de evidencia](E2E/cypress/screenshots/)

## 2. Automatización de API REST - Karate

Automatización de servicios REST de Swagger PetStore.

### Casos validados

- POST - Crear una mascota.
- GET - Consultar una mascota por ID.
- PUT - Actualizar nombre y estado.
- GET - Consultar una mascota por estado.

### Herramientas

- Karate Framework 2.1.5
- Java JDK 24
- Swagger PetStore

### Documentación

- [Instrucciones de ejecución](APIS/readme.txt)
- [Hallazgos y conclusiones](APIS/conclusiones.txt)
- [Reporte de ejecución](APIS/reportes/KarateSummaryReport.pdf)

## 3. Resultados

| Tipo de prueba | Herramienta | Resultado |
|----------------|-------------|-----------|
| E2E | Cypress | Exitoso |
| API REST | Karate |Exitoso |

## 4. Sitios utilizados

- https://www.saucedemo.com/
- https://petstore.swagger.io/