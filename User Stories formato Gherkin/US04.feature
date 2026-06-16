Feature: US04 - Mapa visual del estado de parcelas
  Como gestor agrícola
  Quiero ver un mapa interactivo de mis terrenos
  Para identificar rápidamente áreas con alertas.

  Scenario: Happy path - visualización de alertas
    Given que los sensores reportan anomalías críticas
    When el gestor abre la interfaz
    Then el sistema resalta en rojo las parcelas con problemas en el mapa.

    Examples:

      | tipo_usuario | anomalía_detectada   | id_parcela | color_resaltado |
      | gestor       | Humedad crítica baja | Parcela A  | Rojo            |
      | gestor       | Temperatura extrema  | Parcela C  | Rojo            |

  Scenario: Unhappy - error de carga de mapa
    Given que la conexión es inestable
    When el mapa no logra cargar los archivos visuales
    Then el sistema muestra un mensaje de reintento y carga una lista de texto con las alertas.

    Examples:

      | tipo_usuario | estado_red          | mensaje_sistema                 | alternativa_visual |
      | gestor       | Red inestable       | Error de carga. Reintentar.     | Lista de texto     |
      | gestor       | Conexión intermitente| Error de carga. Reintentar.     | Lista de texto     |

  Scenario: Alt - vista satelital
    Given que el usuario desea ver el terreno real
    When alterna el modo de vista en el mapa
    Then el sistema cambia de una representación vectorial a una imagen satelital actualizada.

    Examples:

      | tipo_usuario | modo_seleccionado   | mapa_salida                     |
      | gestor       | Satelital           | Imagen Satelital Actualizada    |
      | gestor       | Satelital           | Imagen Satelital Actualizada    |

  Scenario: Unhappy - datos de parcela desactualizados
    Given que una parcela ha perdido conexión con sus sensores
    When el usuario la selecciona en el mapa
    Then el sistema muestra un ícono de advertencia indicando la falta de datos actuales.

    Examples:

      | tipo_usuario | id_parcela          | estado_sensor                   | icono_pantalla     |
      | gestor       | Parcela B           | Desconectado                    | Advertencia (Amarillo)|
      | gestor       | Parcela D           | Sin señal                       | Advertencia (Amarillo)|
