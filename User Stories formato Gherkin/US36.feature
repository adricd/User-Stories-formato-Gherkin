Feature: US36 - Visualizar datos de cuenta
  Como usuario registrado
  Quiero visualizar la información de mi cuenta
  Para verificar y consultar mis datos personales dentro de la plataforma.

  Scenario: Happy path
    Given que el usuario inició sesión correctamente
    When accede a la sección “Mi cuenta”
    Then el sistema muestra su información personal registrada.

    Examples:

      | tipo_usuario | usuario_activo   |
      | registrado   | Diana Calixto    |
      | registrado   | Marcelo Liendo   |

  Scenario: Unhappy - error de carga
    Given que ocurre un problema de conexión
    When el usuario intenta visualizar sus datos
    Then el sistema muestra un mensaje indicando que no fue posible cargar la información.

    Examples:

      | tipo_usuario | conexion       | error_consola |
      | registrado   | Sin Internet   | ERR_INTERNET  |
      | registrado   | Red inestable  | TIMEOUT_408   |

  Scenario: Visualización completa de información
    Given que el usuario posee información registrada
    When ingresa a su perfil
    Then el sistema muestra nombre, correo, ubicación y plan activo.

    Examples:

      | tipo_usuario | nombre         | correo                | ubicacion | plan_activo |
      | registrado   | Valentino Espinoza| valen@upc.pe       | Ica       | Profesional |
      | registrado   | Adriana Casas  | adri@upc.pe           | Trujillo  | Básico      |
