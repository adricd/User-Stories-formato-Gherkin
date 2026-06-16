Feature: US25 - Registrar cultivo manualmente
  Como agricultor
  Quiero registrar manualmente información del cultivo
  Para mantener un control organizado de producción agrícola.

  Scenario: Happy path - Registro exitoso
    Given que el usuario ingresa correctamente el tipo de cultivo, variedad, área, fecha, entre otros
    When registra el cultivo
    Then el sistema registrará los datos.

    Examples:

      | tipo_usuario | tipo_cultivo | variedad     | area_hectareas | fecha_siembra |
      | agricultor   | Uva          | Red Globe    | 4.5            | 12/05/2026    |
      | agricultor   | Arándano     | Biloxi       | 8.0            | 01/06/2026    |

  Scenario: Unhappy - Datos incompletos
    Given que el usuario no ingresa el tipo de cultivo, variedad, área, fecha, entre otros
    When intenta registrar el cultivo
    Then el sistema mostrará un mensaje de error.

    Examples:

      | tipo_usuario | campos_faltantes       | mensaje_error                        |
      | agricultor   | Tipo de cultivo, Área  | Error: Complete todos los campos obligatorios|
      | agricultor   | Variedad, Fecha        | Error: Complete todos los campos obligatorios|