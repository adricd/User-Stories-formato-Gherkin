Feature: US11 - Registro de hallazgos fitosanitarios manuales
  Como supervisor de campo
  Quiero registrar manualmente observaciones sobre el estado de las plantas
  Para complementar los datos obtenidos por la IA.

  Scenario: Happy path – registro de observación válido
    Given que el usuario detecta una anomalía no cuantificable por sensores
    When completa el formulario de observación y guarda
    Then el sistema vincula el comentario a la parcela y fecha actual.

    Examples:

      | tipo_usuario     | anomalia_texto              | id_parcela | vinculo_fecha |
      | supervisor_campo | Hojas amarillas en base     | Parcela B  | Hoy           |
      | supervisor_campo | Crecimiento lento en bordes | Parcela D  | Hoy           |

  Scenario: Unhappy – falta de descripción obligatoria
    Given que el usuario intentó guardar una observación sin texto
    When presiona "Guardar"
    Then el sistema resalta el campo de texto en naranja de alerta y bloquea la acción.

    Examples:

      | tipo_usuario     | texto_ingresado | color_alerta | estado_registro |
      | supervisor_campo | [vacío]         | Naranja      | Bloqueado       |
      | supervisor_campo | [vacío]         | Naranja      | Bloqueado       |

  Scenario: Unhappy – error de guardado local por falta de espacio
    Given que el almacenamiento del dispositivo móvil está lleno
    When el usuario intenta guardar el hallazgo
    Then el sistema informa que no hay espacio suficiente y sugiere borrar archivos temporales.

    Examples:

      | tipo_usuario     | espacio_libre | mensaje_sistema                                 |
      | supervisor_campo | 0 MB          | Almacenamiento lleno. Borre archivos temporales |
      | supervisor_campo | 2 MB          | Almacenamiento lleno. Borre archivos temporales |
