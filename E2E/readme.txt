PRUEBAS AUTOMATIZADAS - QA
================================

1. DESCRIPCIÓN
--------------
El ejercicio implementa una prueba funcional automatizada de extremo a extremo
(E2E) para validar el flujo de compra de dos productos en SauceDemo:

https://www.saucedemo.com/

La automatización realiza las siguientes acciones:

1. Inicia sesión con el usuario de prueba standard_user.
2. Agrega dos productos al carrito.
3. Verifica que el carrito contenga dos productos.
4. Visualiza y valida los productos seleccionados.
5. Completa el formulario de compra.
6. Finaliza la compra.
7. Verifica el mensaje "Thank you for your order!".
8. Genera una captura de evidencia y un reporte JUnit en formato XML.

2. REQUISITOS
-------------

- Windows 11 o un sistema operativo compatible con Cypress.
- Node.js 22 o 24.
- npm 10.1 o superior.
- Google Chrome.
- Conexión a Internet para acceder a SauceDemo.

3. ARCHIVOS PRINCIPALES DEL EJERCICIO CYPRESS
---------------------------------------------

- cypress/e2e/saucedemo-compra.cy.js
  Script de la prueba automatizada.

- cypress.config.js
  Configuración principal de Cypress.

- package.json
  Dependencias y datos del proyecto.

- package-lock.json
  Versiones exactas de las dependencias instaladas.

- reports/cypress-saucedemo-final.xml
  Reporte JUnit de la ejecución.

- cypress/screenshots/saucedemo-compra.cy.js/
  Capturas de la confirmación final de la compra.

4. INSTALACIÓN
--------------

Abrir PowerShell o la terminal de Visual Studio Code y ubicarse en la carpeta
del ejercicio de Cypress. Luego ejecutar:

npm install

Si npm informa que el script de instalación de Cypress requiere aprobación,
ejecutar:

npm install-scripts approve cypress
npm rebuild cypress

5. EJECUCIÓN
------------

Ejecución interactiva:

npx cypress open

Ejecución desde la terminal con Google Chrome:

npx cypress run --browser chrome --spec "cypress/e2e/saucedemo-compra.cy.js"

Ejecución con reporte JUnit:

npx cypress run --browser chrome --spec "cypress/e2e/saucedemo-compra.cy.js" --reporter junit --reporter-options "mochaFile=reports/cypress-saucedemo-final.xml,toConsole=true"

6. RESULTADO ESPERADO
---------------------

La ejecución debe finalizar con los siguientes resultados:

- Tests: 1
- Passing: 1
- Failing: 0
- Mensaje final validado: Thank you for your order!
- Reporte generado: reports/cypress-saucedemo-final.xml
- Evidencia generada dentro de cypress/screenshots/

