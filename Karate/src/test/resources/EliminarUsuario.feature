Feature: Eliminar usuario por ID

  Scenario Outline: Eliminar usuario con ID válido
    Given url 'https://serverest.dev'
    And path 'usuarios', '<id>'
    When method DELETE
    Then status 200
    And match response ==
    """
    {
      "message": "Registro excluído com sucesso"
    }
    """
    Examples:
      | id                  |
      | SwR8XWPMGokXmGnA   |
