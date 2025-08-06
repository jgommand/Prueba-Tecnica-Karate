Feature: Actualizar usuario existente

  Scenario: Actualizar nombre y correo de un usuario existente
    Given url 'https://serverest.dev'
    # Crear usuario primero
    And path 'usuarios'
    And request
    """
    {
      "nome": "Carlos QAT",
      "email": "carlos_qa_123417@test.com",
      "password": "carlos123",
      "administrador": "false"
    }
    """
    When method POST
    Then status 201
    * def userId = response._id

    # Actualizar datos del usuario
    Given url 'https://serverest.dev'
    And path 'usuarios', userId
    And request
    """
    {
      "nome": "Carlos Actualizado1",
      "email": "carlos_actualizado19198@test.com",
      "password": "carlos123",
      "administrador": "true"
    }
    """
    When method PUT
    Then status 200
    And match response == { message: "Registro alterado com sucesso" }
