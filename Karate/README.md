
# Proyecto de Automatización de API - Usuarios (Serverest.dev)

##  Descripción
Automatización de pruebas para la API REST de gestión de usuarios usando Karate DSL.

## Requisitos
- Java 11 o superior
- Maven
- Karate DSL

## 📂 Estructura del Proyecto
```
src/test/resources/features/
  - ActualizarDatosUsuario.feature
  - BuscarUsuarioPorID.feature
  - BuscarUsuarioPorIDInexistente.feature
  - EliminarUsuario.feature
  - RegistrarUsuarioConCorreoExistente.feature
  - ListarUsuarios.feature
  - RegistrarUsuario.feature
```

## Casos Cubiertos
- Actualizar informacion de un usuario
- Filtrar un usuario por ID
- Intentar filtrar  un usuario por ID invalido
- Eliminar Usuario
- Listar a todos los usuarios
- Registrar usuario nuevo 
- Intentar registrar a un usuario con correo existente

## Base URL
https://serverest.dev
