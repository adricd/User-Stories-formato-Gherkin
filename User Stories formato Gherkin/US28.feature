Feature: US28 - Visualizar utilidades agrícolas
  Como agricultor
  Quiero visualizar mis utilidades generadas
  Para evaluar el desempeño económico del cultivo.

  Scenario: Happy path
    Given que existen ingresos y costos registrados
    When el usuario accede a “Utilidades”
    Then el sistema calcula y muestra las ganancias netas.

    Examples:

      | tipo_usuario | ingresos | costos |
      | agricultor   | 15000    | 8000   |
      | agricultor   | 42000    | 25000  |

  Scenario: Unhappy - datos incompletos
    Given que faltan registros financieros
    When el usuario intenta calcular utilidades
    Then el sistema muestra una advertencia indicando datos insuficientes.

    Examples:

      | tipo_usuario | datos_faltantes     |
      | agricultor   | Costos de insumos   |
      | agricultor   | Ingresos de campaña |

  Scenario: Visualización gráfica
    Given que existen utilidades calculadas
    When el usuario abre la sección financiera
    Then el sistema muestra gráficos representativos de ganancias.

    Examples:

      | tipo_usuario | grafico_visible     |
      | agricultor   | Barra de utilidades |
      | agricultor   | Lineal de ROI       |