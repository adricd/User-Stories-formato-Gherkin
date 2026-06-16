Feature: US24 - Calcular retorno de inversión agrícola
  Como agricultor
  Quiero visualizar el retorno estimado de mi inversión
  Para evaluar la rentabilidad de mis cultivos.

  Scenario: Happy path - Cálculo correcto de ROI
    Given que el usuario ingresa correctamente los costos e ingresos
    When carga el ROI
    Then el sistema mostrará el cálculo actualizado del ROI.

    Examples:

      | tipo_usuario | ingresos_totales | costos_totales | roi_calculado |
      | agricultor   | 60000            | 40000          | 50%           |
      | agricultor   | 100000           | 50000          | 100%          |

  Scenario: Unhappy path - Información insuficiente
    Given que el usuario no ingresa correctamente los costos e ingresos
    When intenta cargar el ROI
    Then el sistema mostrará un mensaje: “No existen datos suficientes para realizar el cálculo”.

    Examples:

      | tipo_usuario | ingresos_ingresados | costos_ingresados | mensaje_sistema                                      |
      | agricultor   | 0                   | 15000             | No existen datos suficientes para realizar el cálculo|
      | agricultor   | 45000               | [vacío]           | No existen datos suficientes para realizar el cálculo|
