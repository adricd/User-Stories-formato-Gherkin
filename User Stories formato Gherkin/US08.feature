Feature: US08 - Vinculación de sensores IoT
  Como administrador técnico
  Quiero vincular los códigos de los sensores físicos
  Para recibir datos reales de humedad y temperatura en el dashboard.

  Scenario: Happy path – vinculación por código QR
    Given que el sensor es nuevo
    When el usuario escanea el código QR del dispositivo desde la app
    Then el sistema vincula el ID del sensor.

    Examples:

      | tipo_usuario          | estado_sensor | id_detectado      | estado_vinculacion |
      | administrador_tecnico | Nuevo         | SN-QR-2026-XYZ1   | Vinculado Exitoso  |
      | administrador_tecnico | Nuevo         | SN-QR-2026-ABC2   | Vinculado Exitoso  |

  Scenario: Unhappy - sensor incompatible o inactivo
    Given que el ID ingresado no corresponde a los modelos soportados por la plataforma
    When intenta vincular
    Then el sistema informa que el hardware no es reconocido.

    Examples:

      | tipo_usuario          | id_incompatible | mensaje_sistema                |
      | administrador_tecnico | ARDUINO-DIY-01  | El hardware no es reconocido   |
      | administrador_tecnico | SENSOR-TEST-99  | El hardware no es reconocido   |

  Scenario: Alt – ingreso manual de ID
    Given que la cámara del dispositivo no funciona
    When el usuario selecciona "Ingreso manual"
    Then el sistema permite escribir el código alfanumérico del sensor.

    Examples:

      | tipo_usuario          | estado_camara | codigo_escrito | tipo_campo |
      | administrador_tecnico | Rota          | SN9876543210X  | Alfanumérico|
      | administrador_tecnico | Bloqueada     | SN0123456789Y  | Alfanumérico|

  Scenario: Happy path – Confirmación de señal
    Given que la vinculación fue exitosa
    When el sistema recibe el primer paquete de datos
    Then muestra un indicador de "Señal Excelente" en el panel de control.

    Examples:

      | tipo_usuario          | datos_recibidos  | indicador_pantalla | panel_control  |
      | administrador_tecnico | Humedad: 45%     | Señal Excelente    | Dashboard      |
      | administrador_tecnico | Temp: 22°C       | Señal Excelente    | Dashboard      |
