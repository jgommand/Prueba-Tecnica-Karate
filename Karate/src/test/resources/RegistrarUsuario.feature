Feature: Registrar un nuevo usuario

  Scenario Outline: Registrar usuario
    Given url 'https://serverest.dev'
    And path '/usuarios'
    And request
    """
    {
  "nome": <nombre>,
  "email": <correo>,
  "password": <contrasena>,
  "administrador": <rol>
}
    """
    Then method POST
    And status 201
    Examples:
    |nombre|correo|contrasena|rol|
    |jaime costa|luchitotest2@cc.com|jaimeQA123|"false"|
    |carlos javier|carlitostest2@cc.com|carlosQA123|"true"|



