Feature: US40 - Monitorización en tiempo real de los sensores
  Como agricultor
  Quiero visualizar información en tiempo real proveniente de sensores IoT
  Para monitorear continuamente las condiciones de mis cultivos.

  Scenario: Happy path
    Given que los sensores se encuentran conectados correctamente
    When el usuario accede al dashboard
    Then el sistema muestra datos actualizados en tiempo real.

    Examples:

      | tipo_usuario | id_sensor | intervalo_actualizacion |
      | agricultor   | SN-TEMP-01| Cada 5 segundos         |
      | agricultor   | SN-HUM-02 | Cada 5 segundos         |

  Scenario: Unhappy - sensor desconectado
    Given que un sensor pierde conexión
    When el sistema intenta obtener datos
    Then muestra una alerta indicando que el dispositivo está desconectado.

    Examples:

      | tipo_usuario | id_sensor | indicador_visual |
      | agricultor   | SN-TEMP-01| Icono Rojo / Offline|
      | agricultor   | SN-HUM-02 | Icono Rojo / Offline|

  Scenario: Actualización automática de métricas
    Given que los sensores envían nueva información
    When los datos son recibidos
    Then el sistema actualización automáticamente temperatura, humedad y otras métricas visibles.

    Examples:

      | tipo_usuario | temperatura | humedad | timestamp        |
      | agricultor   | 24°C        | 65%     | 10:00 AM         |
      | agricultor   | 18°C        | 80%     | 10:05 AM         |
