Feature: Flujo completo de CRUD en CrudCrud

  Background:
    * url 'https://crudcrud.com/api/55301c6b48c04934a040f5df3a63a5c4'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  Scenario: Crear, obtener, actualizar y eliminar un recurso
    # 1️⃣ Crear recurso
    Given path 'items'
    And request
      """
      {
        "name": "Item Flujo Completo",
        "value": 123
      }
      """
    When method post
    Then status 201
    * def idItem = response._id
    And print 'ID del recurso creado:', idItem

    # 2️⃣ Obtener recurso
    Given path 'items', idItem
    When method get
    Then status 200
    And match response._id == idItem
    And match response.name == "Item Flujo Completo"
    And match response.value == 123

    # 3️⃣ Actualizar recurso
    Given path 'items', idItem
    And request { "name": "Item Actualizado", "value": 999 }
    When method put
    Then status 200

    # Verificar actualización
    Given path 'items', idItem
    When method get
    Then status 200
    And match response.name == "Item Actualizado"
    And match response.value == 999

    # 4️⃣ Eliminar recurso
    Given path 'items', idItem
    When method delete
    Then status 200
    * print 'Recurso eliminado con ID:', idItem
