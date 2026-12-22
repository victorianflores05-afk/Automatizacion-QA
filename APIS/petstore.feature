Feature: Automatizacion de API PetStore

  Scenario: Gestion de una mascota

    # Configuracion de la URL base
    Given url 'https://petstore.swagger.io/v2'

    # Generar ID dinamico
    * def idMascota = Date.now()

    # Definir los datos de la mascota
    * def mascota =
    """
    {
      "id": "#(idMascota)",
      "name": "Firulais",
      "photoUrls": [],
      "status": "available"
    }
    """

    # CASO 1 - Crear una mascota (POST)
    Given path 'pet'
    And request mascota
    When method post
    Then status 200

    # Validar la respuesta
    And match response.id == idMascota
    And match response.name == 'Firulais'
    And match response.status == 'available'

    # Capturar el ID de la mascota creada
    * def petId = response.id

    # Mostrar resultados en consola
    * print 'Mascota creada:', response
    * print 'ID generado:', petId

        # CASO 2 - Consultar mascota por ID (GET)
    Given path 'pet', petId
    When method get
    Then status 200

    # Validar la respuesta
    And match response.id == petId
    And match response.name == 'Firulais'
    And match response.status == 'available'

    # Mostrar resultados en consola
    * print 'Mascota consultada:', response
    * print 'ID consultado:', response.id

        # CASO 3 - Actualizar mascota (PUT)

    # Copiar los datos de la mascota consultada
    * copy mascotaActualizada = response

    # Modificar nombre y estado
    * set mascotaActualizada.name = 'Firulais Actualizado'
    * set mascotaActualizada.status = 'sold'

    # Ejecutar peticion PUT
    Given path 'pet'
    And request mascotaActualizada
    When method put
    Then status 200

    # Validar la respuesta
    And match response.id == petId
    And match response.name == 'Firulais Actualizado'
    And match response.status == 'sold'

    # Mostrar resultados en consola
    * print 'Mascota actualizada:', response
    * print 'Nuevo nombre:', response.name
    * print 'Nuevo estado:', response.status

        # CASO 4 - Consultar mascota por estado (GET)

    # Buscar mascotas con estado sold
    Given path 'pet', 'findByStatus'
    And param status = 'sold'
    When method get
    Then status 200

    # Validar que la respuesta sea una lista
    And match response == '#array'

    # Filtrar la mascota por su ID
    * def resultado = karate.filter(response, function(p){ return p.id == petId })

    # Validar que exista una sola coincidencia
    And match resultado == '#[1]'

    # Validar los datos de la mascota encontrada
    And match resultado[0].id == petId
    And match resultado[0].name == 'Firulais Actualizado'
    And match resultado[0].status == 'sold'

    # Mostrar resultados en consola
    * print 'Total de mascotas vendidas:', response.length
    * print 'Mascota encontrada:', resultado[0]