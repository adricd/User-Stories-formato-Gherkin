Feature: US29 - Registro manual de cultivos
  Como agricultor
  Quiero registrar manualmente información de mis cultivos
  Para mantener organizado el seguimiento agrícola.

  Scenario: Happy path
    Given que el usuario completa todos los campos obligatorios
    When selecciona “Registrar cultivo”
    Then el sistema guarda la información exitosamente.

    Examples:

      | tipo_usuario | cultivo |
      | agricultor   | Quinua  |
      | agricultor   | Espárrago|

  Scenario: Unhappy - campos incompletos
    Given que existen campos vacíos obligatorios
    When el usuario intenta registrar el cultivo
    Then el sistema resalta los campos faltantes e impide continuar.

    Examples:

      | tipo_usuario | campo_vacio         |
      | agricultor   | Fecha de siembra    |
      | agricultor   | Variedad de semilla |

  Scenario: Registro con ubicación
    Given que el usuario selecciona una ubicación válida en el mapa
    When guarda el cultivo
    Then el sistema asocia correctamente la ubicación al registro.

    Examples:

      | tipo_usuario | coordenadas            |
      | agricultor   | -14.0639, -75.7292     |
      | agricultor   | -8.1116, -79.0287      |
