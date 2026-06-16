Feature: US12 - Sincronización de datos en modo offline
  Como operario en zonas de baja cobertura
  Quiero registrar mis actividades de campo sin conexión a internet
  Para que los datos se sincronicen automáticamente cuando recupere la señal.

  Scenario: Happy path – almacenamiento local exitoso
    Given que el dispositivo no detecta señal de internet
    When el usuario guarda un reporte de riego
    Then el sistema almacena la información localmente y muestra un icono de "Pendiente de envío".

    Examples:

      | tipo_usuario | lote_reporte | volumen_riego | icono_pantalla     | estado_registro |
      | operario     | Lote Norte   | 500 Litros    | Pendiente de envío | Guardado Local  |
      | operario     | Lote Sur     | 1200 Litros   | Pendiente de envío | Guardado Local  |

  Scenario: Happy path – sincronización automática al detectar red
    Given que existen reportes guardados localmente
    When el dispositivo detecta una conexión Wi-Fi o 4G estable
    Then el sistema sube los datos a la nube sin intervención del usuario.

    Examples:

      | tipo_usuario | red_detectada | reportes_pendientes | estado_sincronizacion |
      | operario     | Wi-Fi Almacén | 3                   | Completado con éxito  |
      | operario     | 4G Claro      | 1                   | Completado con éxito  |

  Scenario: Alt – sincronización manual forzada
    Given que el usuario recupera señal por pocos segundos
    When presiona el botón "Sincronizar ahora"
    Then el sistema prioriza el envío inmediato de los datos pendientes antes de que se pierda la red.

    Examples:

      | tipo_usuario | duracion_senal | boton_presionado   | prioridad_envio |
      | operario     | 5 segundos     | Sincronizar ahora  | Alta            |
      | operario     | 8 segundos     | Sincronizar ahora  | Alta            |

  Scenario: Unhappy – datos corruptos en caché
    Given un error en el almacenamiento interno del móvil
    When el sistema intenta sincronizar
    Then notifica que el reporte no pudo enviarse y ofrece la opción de "Recuperar y Reintentar".

    Examples:

      | tipo_usuario | error_interno    | mensaje_notificacion     | accion_disponible    |
      | operario     | CACHE_CORRUPT_01 | Error al enviar reporte  | Recuperar y Reintentar|
      | operario     | DISK_WRITE_ERR   | Error al enviar reporte  | Recuperar y Reintentar|
