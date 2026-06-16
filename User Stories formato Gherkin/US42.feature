Feature: US42 - Exportar resumen completo financiero en Excel
  Como gestor
  Quiero exportar apartado de Finanzas completo en Excel
  Para integración con software contable externo.

  Scenario: Happy path
    Given que existen registros financieros almacenados
    When el gestor selecciona la opción “Exportar a Excel”
    Then el sistema genera y descarga correctamente el archivo con la información financiera.

    Examples:

      | tipo_usuario | nombre_archivo_generado   | filas_exportadas |
      | gestor       | Reporte_Finanzas_2026.xlsx| 150              |
      | gestor       | Balance_Q1_AgroSmart.xlsx | 45               |

  Scenario: Unhappy - sin datos financieros
    Given que no existen registros financieros disponibles
    When el gestor intenta exportar el reporte
    Then el sistema muestra un mensaje indicando que no hay información para exportar.

    Examples:

      | tipo_usuario | alerta_sistema                    |
      | gestor       | No existen registros comerciales  |
      | gestor       | Tabla vacía, operación cancelada  |
