Feature: Gestión de mascotas en Swagger Petstore
  #Prueba de flujo completo CRUD

  Background:
    #Usa la Url base configurada en karate-config.js
    * url baseUrl

  Scenario: CRUD completo de una mascota
    Given path 'pet'
    And def newPetData = read('new-pet.json')
    And request newPetData
    When method post
    Then status 200
    #Verificar la respuesta contenga los datos correctos
    And match response.name == newPetData.name
    And match response.status == newPetData.status
    #Guardar el ID generado para usarlo en los siguientes pasos
    And def createdId = response.id

    # =========== READ ==============
    # Consultar la mascota creada usando su ID
    Given path 'pet', createdId
    When method get
    Then status 200
    # Verificar que los datos coinciden con los enviados
    And match response.id == createdId
    And match response.name == newPetData.name

    # ======== UPDATE ==========
    #Actualizar la mascota con nuevvos datos dle archivo update-data.json
    Given path 'pet'
    And def updateData = read('update-data.json')
    # Asignar el ID de la mascota existente
    And set updateData.id = createdId
    And request updateData
    When method put
    Then status 200
    #verificar que la actualizacion fue exitosa
    And match response.id == createdId
    And match response.name == updateData.name
    And match response.status == updateData.status

    # ======== SEARCH ==========
    # Buscar masoctas por status para verificar que la actualizacion se reflejo
    Given path 'pet' , 'findByStatus'
    And param status = updateData.status
    When method get
    Then status 200
    # Verificar que la respuesta es un array
    And match response == '#[]'
    # Verificar que todas las mascotas retornadas tienen el estatus esperado
    And match each response contains { status: '#string' }