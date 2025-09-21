Feature: Eliminar un recurso en CrudCrud

  Background:
    * url 'https://crudcrud.com/api/55301c6b48c04934a040f5df3a63a5c4'
    * header Accept = 'application/json'

  Scenario: Crear y luego eliminar el recurso
    Given path 'items'
    And request
      """
      {
        "name": "Item a eliminar",
        "value": 400
      }
      """
    When method post
    Then status 201
    * def idItem = response._id

    Given path 'items', idItem
    When method delete
    Then status 200
    * print 'Item eliminado con ID:', idItem
