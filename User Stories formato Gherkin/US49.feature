Feature: US49 - Filtrar insumos por nombre, categoría, estado.
  Como gestor
  Quiero filtrar la lista de insumos agrícolas por nombre, categoría y estado
  Para encontrar rápidamente productos específicos y tomar decisiones de reabastecimiento.

  Scenario: Happy path
    Given que el usuario escriba el insumo que desea buscar, su categoría o estado
    When presione buscar
    Then el sistema filtrará los insumos por la búsqueda más similar.

    Examples:

      | tipo_usuario | termino_busqueda | categoria_detectada | estado_insumo |
      | gestor       | Fertilizantes    | Nutrientes          | Stock Alto    |
      | gestor       | Insecticida      | Químicos            | Stock Mínimo  |

  Scenario: Unhappy
    Given que el usuario aplique un filtro sin resultados coincidentes
    When presione buscar
    Then el sistema listará todos los insumos registrados.

    Examples:

      | tipo_usuario | termino_busqueda  | resultado_esperado       |
      | gestor       | InsumoInexistente | Lista completa sin filtros|
      | gestor       | ErroXyZ           | Lista completa sin filtros|