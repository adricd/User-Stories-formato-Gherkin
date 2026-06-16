Feature: US02 - Recuperación de contraseña a través de correo electrónico
  Como usuario registrado
  Quiero poder restablecer mi contraseña mediante mi correo electrónico
  Para recuperar el acceso a mi cuenta en caso de olvidarla.

  Scenario: Happy path - envío de enlace
    Given que el usuario ingresa su correo electrónico registrado
    When selecciona la opción “¿Olvidaste tu contraseña?”
    Then el sistema envía un enlace de restablecimiento de contraseña al correo proporcionado.

    Examples:

      | tipo_usuario | correo_recuperacion   | estado_envio                 |
      | registrado   | diana.calixto@upc.pe  | Enlace enviado exitosamente  |
      | registrado   | marcelo.liendo@upc.pe | Enlace enviado exitosamente  |

  Scenario: Unhappy - correo no existente
    Given que el usuario ingresado no se encuentra registrado en el sistema
    When intenta recuperar la cuenta
    Then el sistema indica que el usuario no existe.

    Examples:

      | tipo_usuario | correo_inexistente    | mensaje_error                |
      | registrado   | intruso@gmail.com     | El usuario no existe         |
      | registrado   | correo_falso@yahoo.com| El usuario no existe         |

  Scenario: Alt – enlace caducado
    Given que el usuario intenta usar un enlace de recuperación con más de 24 horas de haberse creado
    When hace clic en el enlace
    Then el sistema muestra un mensaje de “Enlace caducado”.

    Examples:

      | tipo_usuario | horas_transcurridas   | mensaje_pantalla             |
      | registrado   | 26 horas              | Enlace caducado              |
      | registrado   | 48 horas              | Enlace caducado              |
