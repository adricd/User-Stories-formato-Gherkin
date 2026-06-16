Feature: US27 - Restablecer contraseña mediante código de verificación
  Como usuario registrado
  Quiero restablecer mi contraseña usando un código de verificación
  Para recuperar el acceso a mi cuenta de manera segura.

  Scenario: Happy path - Restablecimiento exitoso
    Given que el usuario ingrese correctamente el código enviado a su correo
    When el registrará la nueva contraseña válida
    Then el sistema actualizará la contraseña exitosamente.

    Examples:

      | tipo_usuario | codigo |
      | registrado   | 482015 |
      | registrado   | 937104 |

  Scenario: Unhappy Path - Código inválido
    Given que el usuario ingresó incorrectamente el código enviado a su correo
    When presione continuar
    Then el sistema mostrará el mensaje “El código ingresado es invalido.”

    Examples:

      | tipo_usuario | intento |
      | registrado   | 000000  |
      | registrado   | 123456  |
