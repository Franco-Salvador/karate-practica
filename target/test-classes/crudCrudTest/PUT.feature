Feature: Actualizar completamente un recurso en CrudCrud

  Background:
    * url 'https://crudcrud.com/api/55301c6b48c04934a040f5df3a63a5c4'
    * header Content-Type = 'application/json'

  Scenario: Crear y luego actualizar con PUT
    # Crear recurso
    Given path 'items'
    And request { "name": "Item a actualizar", "value": 100 }
    When method post
    Then status 201
    * def idItem = response._id

    # Actualizar completamente
    Given path 'items', idItem
    And request { "name": "Item actualizado", "value": 999 }
    When method put
    Then status 200

    # Verificar con GET
    Given path 'items', idItem
    When method get
    Then status 200
    And match response.name == "Item actualizado"
    And match response.value == 999
