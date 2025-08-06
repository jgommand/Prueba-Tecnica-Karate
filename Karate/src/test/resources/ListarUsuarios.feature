Feature: Listar todos los usuarios

  Scenario: Obtener lista de todos los usuarios
    Given url 'https://serverest.dev'
    And path '/usuarios'
    When method GET
    Then status 200
    And match response.quantidade == '#number'
    And match each response.usuarios[*] == { nome: '#string', email: '#string', password: '#string', administrador: '#string', _id: '#string' }

