Feature: Buscar usuario por ID

  Scenario Outline: Buscar usuario con ID unico
    Given url 'https://serverest.dev'
    And path 'usuarios', '<id>'
    When method GET
    Then status 200
    And match response ==
    """
    {
      nome: '#string',
      email: '#string',
      password: '#string',
      administrador: '#string',
      _id: '#string'
    }
    """

    Examples:
      | id                  |
      | z3ZtWcGv7BXDrctM    |
      | zFy1GCkcPOvwoqXP   |


