Feature: US17 - Autocontrol de integridad del firmware de sensores
  Como administrador del sistema
  Quiero que los sensores realicen un autodiagnóstico de su firmware periódicamente
  Para asegurar que no han sido vulnerados o que no presentan errores de ejecución internos.

  Scenario: Happy path – autodiagnóstico satisfactorio
    Given que el sensor completa su ciclo de revisión interna
    When reporta su estado al sistema
    Then el dashboard muestra un icono de "Software Verificado" junto al ID del dispositivo.

    Examples:

      | tipo_usuario  | id_sensor  | estado_firmware | icono_visible        |
      | administrador | SN-IOT-001 | OK_INTEGRITY    | Software Verificado  |
      | administrador | SN-IOT-002 | OK_INTEGRITY    | Software Verificado  |

  Scenario: Unhappy – detección de versión de firmware obsoleta
    Given que el sensor tiene una versión antigua
    When se conecta al sistema
    Then el dashboard muestra una alerta de "Actualización Requerida" y restringe ciertas funciones avanzadas por seguridad.

    Examples:

      | tipo_usuario  | id_sensor  | version_detectada | alerta_dashboard       |
      | administrador | SN-IOT-005 | v1.0.2 (Obsoleta) | Actualización Requerida|
      | administrador | SN-IOT-008 | v1.1.0 (Obsoleta) | Actualización Requerida|

  Scenario: Alt – actualización remota
    Given que existe una nueva versión de software
    When el administrador presiona "Actualizar vía remota"
    Then el sistema envía el paquete de datos al sensor y reinicia el dispositivo automáticamente al finalizar.

    Examples:

      | tipo_usuario  | id_sensor  | version_nueva | boton_accion            | estado_final |
      | administrador | SN-IOT-005 | v2.0.1        | Actualizar vía remota   | Reiniciado   |
      | administrador | SN-IOT-008 | v2.0.1        | Actualizar vía remota   | Reiniciado   |

  Scenario: Unhappy – fallo durante la actualización remota
    Given que la señal se interrumpió durante la descarga del software
    When el sensor detecta un archivo corrupto
    Then revierte automáticamente a la versión anterior estable y notifica el fallo al administrador.

    Examples:

      | tipo_usuario  | id_sensor  | error_descarga   | version_revertida | notificacion_admin    |
      | administrador | SN-IOT-005 | CRITICAL_DROP_50 | v1.0.2            | Fallo de actualización|
      | administrador | SN-IOT-008 | TIMEOUT_STREAM   | v1.1.0            | Fallo de actualización|

  Scenario: Preferencia – programación de actualizaciones en horas muertas
    Given que la actualización inhabilita el sensor por unos minutos
    When el usuario configura el horario
    Then el sistema solo intenta actualizar los dispositivos entre las 12:00 AM y 4:00 AM.

    Examples:

      | tipo_usuario  | horario_configurado | ventana_tiempo     | estado_proceso |
      | administrador | Horas Muertas       | 12:00 AM - 4:00 AM | En espera      |
      | administrador | Horas Muertas       | 12:00 AM - 4:00 AM | En espera      |
