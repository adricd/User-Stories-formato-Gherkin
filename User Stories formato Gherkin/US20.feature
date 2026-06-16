
Feature: US20 - Resumen de métricas en el Dashboard
  Como gestor agrícola
  Quiero visualizar tarjetas informativas con el total de parcelas, equipos y trabajadores en la pantalla de inicio
  Para conocer el estado general del fundo de un solo vistazo.

  Scenario: Happy path – visualización de totales
    Given que el usuario ingresa a la plataforma
    When carga el dashboard
    Then el sistema muestra resúmenes de los registros más importantes.

    Examples:

      | tipo_usuario | total_parcelas | total_equipos | total_trabajadores | vista_pantalla |
      | gestor       | 12             | 45            | 28                 | Dashboard      |
      | gestor       | 4              | 10            | 8                  | Dashboard      |

  Scenario: Unhappy – datos no disponibles
    Given que no hay datos disponibles
    When el usuario entra al Dashboard
    Then el sistema muestra un valor de "0" o un guión ("-") en las tarjetas de métricas.

    Examples:

      | tipo_usuario | estado_base_datos | valor_parcelas | valor_equipos | valor_trabajadores |
      | gestor       | Vacía             | 0              | 0             | 0                  |
      | gestor       | Sin registros     | -              | -             | -                  |
