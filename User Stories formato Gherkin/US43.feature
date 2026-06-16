Feature: US43 - Visualizar detalles de cada sensor
  Como agricultor
  Quiero visualizar información detallada de cada sensor IoT registrado
  Para monitorear el estado y funcionamiento de los dispositivos asociados a mis cultivos.

  Scenario: Happy path
    Given que existen sensores registrados
    When el usuario selecciona un sensor específico
    Then el sistema muestra información detallada del dispositivo y sus métricas actuales.

    Examples:

      | tipo_usuario | id_sensor | modelo_fabricante | bateria_restante |
      | agricultor   | SN-IOT-01 | AgriSense v2      | 89%              |
      | agricultor   | SN-IOT-02 | EcoNode X         | 45%              |

  Scenario: Unhappy - sensor sin conexión
    Given que el sensor se encuentra desconectado
    When el usuario intenta visualizar sus detalles
    Then el sistema muestra un mensaje indicando pérdida de conexión.

    Examples:

      | tipo_usuario | id_sensor | horas_desconectado|
      | agricultor   | SN-IOT-01 | 3 horas           |
      | agricultor   | SN-IOT-02 | 24 horas          |
