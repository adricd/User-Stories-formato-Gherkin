
Feature: US44 - Exportar historial de fotos de plagas analizadas a PDF
  Como supervisor
  Quiero exportar historial de fotos de plagas analizadas en PDF
  Para compartir con expertos externos.

  Scenario: Happy Path
    Given que el usuario selecciona todas o varias fotos
    When presiona “Exportar”
    Then el sistema generará un documento con miniaturas, diagnóstico de IA y fecha.

    Examples:

      | tipo_usuario | cantidad_fotos | tamano_pdf  |
      | supervisor   | 4              | 2.4 MB      |
      | supervisor   | 15             | 8.1 MB      |

  Scenario: Unhappy path
    Given que el usuario intenta exportar sin seleccionar ninguna foto
    When presiona “Exportar”
    Then el sistema mostrará un mensaje “Seleccionar al menos una foto para exportar”.

    Examples:

      | tipo_usuario | fotos_seleccionadas |
      | supervisor   | 0                   |
      | supervisor   | Ninguna             |
