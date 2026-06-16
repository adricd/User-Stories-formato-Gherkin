Feature: US35 - Inicio de sesión
  Como usuario registrado
  Quiero iniciar sesión con mi correo y contraseña
  Para acceder a mi cuenta en AgroSmart.

  Scenario: Happy Path - Inicio de sesión exitoso
    Given que el usuario ingresa las credenciales de su cuenta correctamente
    When el usuario presiona ingresar
    Then el sistema iniciará sesión correctamente y lo dirigirá a la pantalla de inicio.

    Examples:

      | tipo_usuario | correo                  | contrasenia    |
      | registrado   | diana.calixto@upc.pe    | ClaveSegura123 |
      | registrado   | marcelo.liendo@upc.pe   | AgroSmart2026  |

  Scenario: Unhappy Path - Credenciales incorrectas
    Given que el usuario ingresa las credenciales de su cuenta incorrectamente
    When el usuario presiona ingresar
    Then el sistema no iniciará sesión y mostrará un mensaje de error.

    Examples:

      | tipo_usuario | correo                  | contrasenia    |
      | registrado   | diana.calixto@upc.pe    | errónea999     |
      | registrado   | marcelo.liendo@upc.pe   | passwordabc    |

  Scenario: Unhappy Path - Cuenta no registrada
    Given que el usuario ingresa credenciales no existentes
    When el usuario presiona ingresar
    Then el sistema mostrará un mensaje de error.

    Examples:

      | tipo_usuario | correo                  | mensaje_error              |
      | registrado   | usuario.falso@gmail.com | Esta cuenta no está registrada|
      | registrado   | no_existo@outlook.com   | Esta cuenta no está registrada|
