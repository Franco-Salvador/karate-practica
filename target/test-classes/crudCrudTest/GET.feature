Feature: Obtener un recurso por ID de CrudCrud

  Background:
    * url 'https://crudcrud.com/api/55301c6b48c04934a040f5df3a63a5c4'
    * header Accept = 'application/json'

  Scenario: Crear y luego obtener el recurso
    Given path 'items'
    And request
      """
      {
        "name": "Item a obtener",
        "value": 200
      }
      """
    When method post
    Then status 201
    * def idCreado = response._id

    Given path 'items', idCreado
    When method get
    Then status 200
    And match response._id == idCreado
    And match response.name == "Item a obtener"
