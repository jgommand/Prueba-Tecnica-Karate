Feature: Buscar usuario por ID inexistente

  Scenario Outline: Buscar usuario con ID inexistente
    Given url 'https://serverest.dev'
    And path 'usuarios', '<id>'
    When method GET
    Then status 400
    And match response ==
    """
    {
      "message": "Usuário não encontrado"
    }
    """
    Examples:
      | id               |
      | yR3lPFH2EGIrRPFl |
      | yR3lPFH2EGIrRRFl |
