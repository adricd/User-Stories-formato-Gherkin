Feature: US26 - Gestionar suscripción del usuario
  Como usuario premium
  Quiero visualizar y modificar mi plan de suscripción
  Para acceder a funcionalidades acordes a mis necesidades.

  Scenario: Happy path - Cambio exitoso de plan
    Given que el usuario tiene una suscripción activa
    When el selecciona un nuevo plan y confirma el cambio
    Then el sistema actualizará el plan correctamente.

    Examples:

      | tipo_usuario | plan_actual | plan_nuevo    |
      | premium      | Profesional | Empresarial   |
      | premium      | Básico      | Profesional   |

  Scenario: Unhappy Path - Error en actualización
    Given que el sistema tenga un fallo de conexión
    When el usuario intente cambiar de plan
    Then el sistema mostrará un mensaje de error y mantendrá el plan anterior.

    Examples:

      | tipo_usuario | error                   |
      | premium      | Timeout de conexión     |
      | premium      | Error 503 Servidor      |
