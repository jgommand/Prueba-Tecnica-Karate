Feature: Registrar nuevo usuario

  Scenario Outline: Intentar registrar usuario con email existente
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
    And status 400
    Examples:
      |nombre|correo|contrasena|rol|
      |carla arevalo|luchitotest2@cc.com|toribioQA123|"true"|
      |jacinto perez|carlitostest2@cc.com|sanchezQA123|"false"|