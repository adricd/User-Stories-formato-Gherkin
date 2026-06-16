Feature: US32 - Modificar datos de cuenta
  Como usuario
  Quiero actualizar mi información personal
  Para mantener mis datos actualizados.

  Scenario: Happy Path — Modificación exitosa
    Given que el usuario ingresa datos válidos
    When selecciona “Modificar”
    Then el sistema debe actualizar la información correctamente.

    Examples:

      | tipo_usuario | campo_actualizado | nuevo_valor       |
      | usuario      | Teléfono          | +51987654321      |
      | usuario      | Nombre            | Juan Pérez        |

  Scenario: Unhappy Path — Correo inválido
    Given que el usuario ingresa el formato incorrecto
    When el usuario intenta guardar los cambios
    Then el sistema impedira la actualización.

    Examples:

      | tipo_usuario | correo_ingresado | motivo_error      |
      | usuario      | juan.perez#gmail | Falta arroba      |
      | usuario      | @agrosmart.com   | Sin usuario       |

  Scenario: Unhappy Path — Datos inválidos
    Given que el usuario no ingresa datos en ninguna casilla obligatoria
    When el usuario intenta guardar los cambios
    Then el sistema impedirá la actualización.

    Examples:

      | tipo_usuario | campos_vacios              |
      | usuario      | Nombre, Correo             |
      | usuario      | Todos los campos obligatorios|
