Feature: US31 - Cierre de sesión segura
  Como usuario autenticado
  Quiero cerrar sesión de manera segura
  Para proteger el acceso a mi información.

  Scenario: Happy Path - Cierre exitoso
    Given que el usuario se encuentra autenticado
    When selecciona “Cerrar Sesión”
    Then el sistema finalizará la sesión correctamente.

    Examples:

      | tipo_usuario | token_estado  |
      | autenticado  | Revocado      |
      | autenticado  | Eliminado     |

  Scenario: Unhappy Path — Error de conexión
    Given que existe un problema de conexión en el sistema
    When el usuario intenta cerrar sesión
    Then el sistema debe cerrar la sesión localmente.

    Examples:

      | tipo_usuario | conexion |
      | autenticado  | Offline  |
      | autenticado  | Sin Red  |