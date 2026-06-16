Feature: US38 - Visualizar módulo de finanzas
  Como agricultor
  Quiero visualizar información financiera relacionada con mis cultivos
  Para analizar costos, ganancias y rendimiento económico.

  Scenario: Happy path
    Given que existen registros financieros almacenados
    When el usuario accede al módulo de finanzas
    Then el sistema muestra gráficos e indicadores económicos actualizados.

    Examples:

      | tipo_usuario | graficos_visibles | KPI_principal    |
      | agricultor   | Barra de Costos   | Margen de Utilidad|
      | agricultor   | Pastel de Gastos  | ROI Proyectado   |

  Scenario: Unhappy - sin registros financieros
    Given que no existen datos financieros registrados
    When el usuario ingresa al módulo
    Then el sistema muestra un mensaje indicando ausencia de información.

    Examples:

      | tipo_usuario | mensaje_pantalla                  |
      | agricultor   | Registre un ingreso para empezar  |
      | agricultor   | Aún no cuenta con datos contables |

  Scenario: Alt - Actualización dinámica de datos
    Given que el usuario registra nueva información económica
    When el sistema procesa los datos
    Then el módulo financiero actualiza automáticamente los indicadores.

    Examples:

      | tipo_usuario | nuevos_datos      | KPI_actualizado   |
      | agricultor   | Gasto Fertilizante| Costos Totales    |
      | agricultor   | Venta de Cosecha  | Utilidad Neta     |