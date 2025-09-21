Feature: Crear un recurso en CrudCrud

  Background:
    * url 'https://crudcrud.com/api/55301c6b48c04934a040f5df3a63a5c4'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  Scenario: Crear un nuevo recurso exitosamente
    Given path 'items'
    And request
      """
      {
        "name": "Item de prueba",
        "value": 100
      }
      """
    When method post
    Then status 201
    * def idItem = response._id
    And match response.name == "Item de prueba"
    * print 'ID del nuevo item:', idItem