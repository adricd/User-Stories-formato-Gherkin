Feature: US48 - Recibir alertas de stock mínimo en inventario por correo electrónico
  Como gestor agrícola
  Quiero recibir notificaciones por correo electrónico cuando un insumo alcance su nivel de stock mínimo configurado
  Para evitar desabastecimientos en plena campaña sin tener que revisar el inventario manualmente.

  Scenario: Happy path
    Given que el stock de un fertilizante baja del 10%
    When se procesa el inventario
    Then el sistema envía un correo al usuario con el nombre del insumo, cantidad restante.

    Examples:

      | tipo_usuario | insumo       | cantidad_restante | nivel_alerta |
      | gestor       | Nitrato Amonio| 5 kg              | Crítico      |
      | gestor       | Urea Agrícola | 2 L               | Crítico      |

  Scenario: Unhappy
    Given que el usuario no configuró el stock mínimo para ese insumo
    When al bajar el stock
    Then el sistema no envía alerta automática.

    Examples:

      | tipo_usuario | insumo        | estado_configuracion |
      | gestor       | Compost Orgánico| Sin umbral fijado  |
      | gestor       | Azufre polvo  | Por defecto (0)      |
