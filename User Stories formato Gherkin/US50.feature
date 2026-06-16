Feature: US50 - Filtrar alertas importantes por tipo y riesgo.
  Como gestor
  Quiero filtrar las alertas del sistema por tipo (clima, plagas, riego, inventario) y por nivel de riesgo (alto, medio, bajo)
  Para enfocarme primero en las alertas críticas que requieren acción inmediata sin distraerme con notificaciones menores.

  Scenario: Happy path
    Given que el usuario escriba la alerta que desea buscar, su nivel de riesgo
    When presione buscar
    Then el sistema filtrará las alertas por la búsqueda más similar.

    Examples:

      | tipo_usuario | riesgo_buscado | tipo_alerta |
      | gestor       | Alto           | Plagas      |
      | gestor       | Alto           | Clima       |

  Scenario: Unhappy
    Given que el usuario aplique un filtro sin resultados coincidentes
    When presione buscar
    Then el sistema listará todas las registradas.

    Examples:

      | tipo_usuario | riesgo_buscado | contingencia             |
      | gestor       | Desconocido    | Muestra todas las alertas|
      | gestor       | Ninguno        | Muestra todas las alertas|