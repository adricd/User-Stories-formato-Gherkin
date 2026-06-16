Feature: US06 - Exportación de reportes financieros
  Como gestor
  Quiero exportar mis balances de ganancias y pérdidas en formato PDF
  Para presentarlos ante entidades financieras o socios estratégicos.

  Scenario: Happy path - descarga de PDF
    Given que el usuario selecciona un periodo de tiempo
    When presiona “Exportar”
    Then el sistema genera un PDF que incluye el logo del fundo y la tipografía Roca Two.

    Examples:

      | tipo_usuario | periodo_seleccionado | tipografia_documento | logo_incluido        |
      | gestor       | Q1 - 2026            | Roca Two             | logo_fundo_ica.png   |
      | gestor       | Año Completo 2025    | Roca Two             | marca_agro_norte.jpg |

  Scenario: Unhappy - reporte vacío
    Given que no se ha ingresado gastos ni ingresos en el período seleccionado
    When el usuario intenta exportar
    Then el sistema bloquea la acción indicando que no hay datos.

    Examples:

      | tipo_usuario | periodo_seleccionado | total_movimientos | mensaje_bloqueo                         |
      | gestor       | Enero 2026           | 0                 | No hay datos en el período seleccionado |
      | gestor       | Q4 - 2025            | 0                 | No hay datos en el período seleccionado |

  Scenario: Unhappy - fallo en la generación
    Given un error interno del servidor
    When el usuario intenta descargar el reporte
    Then el sistema notifica el error y ofrece reintentar en un minuto.

    Examples:

      | tipo_usuario | estado_error         | mensaje_consola | accion_ofrecida         |
      | gestor       | Error interno 502    | PDF_GEN_FAIL    | Reintentar en un minuto |
      | gestor       | Error de compilación | SERVER_BUSY     | Reintentar en un minuto |
