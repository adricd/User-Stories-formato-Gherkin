Feature: US19 - Autenticación de dos factores
  Como gestor agrícola con datos financieros sensibles
  Quiero activar la autenticación de dos factores
  Para añadir una capa extra de seguridad a mi cuenta administrativa.

  Scenario: Happy path – inicio de sesión con 2FA
    Given que el usuario tiene activada la función
    When ingresa su contraseña correcta
    Then el sistema solicita un código de 6 dígitos enviado a su móvil para completar el acceso.

    Examples:

      | tipo_usuario | contraseña_estado | elemento_solicitado    | medio_envio |
      | gestor       | Correcta          | Código de 6 dígitos    | SMS Móvil   |
      | gestor       | Correcta          | Código de 6 dígitos    | SMS Móvil   |

  Scenario: Unhappy – código de verificación expirado
    Given que el usuario tardó más de 5 minutos en ingresar el código
    When intenta validarlo
    Then el sistema muestra "Código caducado" y solicita generar uno nuevo.

    Examples:

      | tipo_usuario | tiempo_espera | mensaje_error   | accion_requerida    |
      | gestor       | 6 minutos     | Código caducado | Generar uno nuevo   |
      | gestor       | 10 minutos    | Código caducado | Generar uno nuevo   |

  Scenario: Preferencia – confiar en dispositivo actual
    Given que el usuario usa su computadora personal
    When marca "No volver a pedir en este equipo"
    Then el sistema omite el 2FA en ese navegador específico por 15 días.

    Examples:

      | tipo_usuario | dispositivo_tipo | casilla_seleccionada              | dias_omision |
      | gestor       | Laptop ASUS      | No volver a pedir en este equipo  | 15 días      |
      | gestor       | PC Oficina       | No volver a pedir en este equipo  | 15 días      |

  Scenario: Unhappy – intentos fallidos de código
    Given que se ingresó un código incorrecto 3 veces
    When se intenta una cuarta vez
    Then el sistema bloquea el acceso por 10 minutos y envía un correo de advertencia por posible intrusión.

    Examples:

      | tipo_usuario | intentos_fallidos | bloqueo_duracion | notificacion_seguridad |
      | gestor       | 3                 | 10 minutos       | Correo enviado         |
      | gestor       | 3                 | 10clock minutos  | Correo enviado         |
