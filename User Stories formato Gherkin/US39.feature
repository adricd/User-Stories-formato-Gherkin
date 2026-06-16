Feature: US39 - Listado de alertas históricas
  Como agricultor
  Quiero visualizar un historial de alertas generadas previamente
  Para consultar eventos y riesgos ocurridos en mis cultivos.

  Scenario: Happy path
    Given que existen alertas registradas
    When el usuario accede al historial de alertas
    Then el sistema muestra la lista ordenada cronológicamente.

    Examples:

      | tipo_usuario | primera_alerta     | ultima_alerta      |
      | agricultor   | Helada (Enero)     | Plaga (Marzo)      |
      | agricultor   | Sequía (Febrero)   | Exceso Agua (Abril)|

  Scenario: Unhappy - historial vacío
    Given que no existen alertas registradas
    When el usuario abre la sección
    Then el sistema muestra un mensaje indicando que no hay alertas históricas disponibles.

    Examples:

      | tipo_usuario | texto_vacio                       |
      | agricultor   | Historial de alertas limpio       |
      | agricultor   | No se encontraron registros de riesgo|

  Scenario: Preferencia - Visualización detallada de alertas
    Given que el usuario selecciona una alerta del historial
    When visualiza el detalle
    Then el sistema muestra fecha, tipo y nivel de riesgo asociado.

    Examples:

      | tipo_usuario | id_alerta | tipo_alerta | nivel_riesgo |
      | agricultor   | AL-401    | Plaga       | Alto         |
      | agricultor   | AL-402    | Clima       | Medio        |
