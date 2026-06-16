Feature: US05 - Comparativa de rendimiento histórico
  Como inversionista agrícola
  Quiero comparar el rendimiento de la campaña actual con las anteriores
  Para evaluar la efectividad de las estrategias implementadas.

  Scenario: Happy path - generación de gráfico
    Given que existen datos de campañas pasadas
    When el usuario selecciona “Histórico”
    Then el sistema genera una gráfica de barras comparativa de rendimiento.

    Examples:

      | tipo_usuario  | campañas_encontradas | tipo_grafica                  |
      | inversionista | 3                    | Gráfica de barras comparativa |
      | inversionista | 5                    | Gráfica de barras comparativa |

  Scenario: Unhappy - sin datos suficientes
    Given que es la primera campaña registrada en la aplicación
    When el usuario intenta comparar
    Then el sistema informa que se requiere completar un ciclo para habilitar esta función.

    Examples:

      | tipo_usuario  | historial_campañas | mensaje_sistema                                             |
      | inversionista | 0                  | Se requiere completar un ciclo para habilitar esta función |
      | inversionista | Ninguna            | Se requiere completar un ciclo para habilitar esta función |

  Scenario: Preferencia - selección de indicador de desempeño de comparación
    Given que el usuario quiere comparar ingresos y no solo producción
    When cambia la métrica a “Utilidad bruta”
    Then el sistema actualiza los ejes del gráfico.

    Examples:

      | tipo_usuario  | metrica_seleccionada | eje_y_actualizado          |
      | inversionista | Utilidad bruta       | Monto en moneda ($ / S/.)  |
      | inversionista | Utilidad bruta       | Monto en moneda ($ / S/.)  |

  Scenario: Unhappy - error en procesamiento de datos
    Given que el volumen de datos históricos es muy alto y el servidor falla
    When el usuario solicita la gráfica
    Then el sistema ofrece enviar el reporte detallado al correo electrónico.

    Examples:

      | tipo_usuario  | estado_servidor    | mensaje_sistema                                         |
      | inversionista | Error 500 (Carga)  | El gráfico tarda demasiado. ¿Deseas recibirlo por email? |
      | inversionista | Timeout de proceso | El gráfico tarda demasiado. ¿Deseas recibirlo por email? |
