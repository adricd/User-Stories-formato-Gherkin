Feature: US15 - Visualización de tendencias de humedad del suelo
  Como gestor agrícola
  Quiero ver gráficos de tendencia de los datos recolectados por los sensores en la última semana
  Para entender el comportamiento hídrico del cultivo y ajustar los ciclos de riego.

  Scenario: Happy path – gráfico de líneas de humedad
    Given que existen lecturas constantes
    When el usuario selecciona una parcela
    Then el sistema muestra una gráfica de líneas que representa las subidas y bajadas de humedad según los riegos aplicados.

    Examples:

      | tipo_usuario | id_parcela | lecturas_estado | tipo_grafico      | representacion_datos |
      | gestor       | Parcela A  | Constantes      | Gráfica de líneas | Ciclos de riego      |
      | gestor       | Parcela B  | Constantes      | Gráfica de líneas | Ciclos de riego      |

  Scenario: Unhappy – periodo sin datos registrados
    Given que hubo una caída de señal de 2 days
    When se visualiza la tendencia semanal
    Then el sistema muestra una línea punteada o un vacío en el gráfico indicando la ausencia de información.

    Examples:

      | tipo_usuario | dias_sin_senal | vista_grafico | elemento_visual  | significado_visual |
      | gestor       | 2 días         | Semanal       | Línea punteada   | Ausencia de datos  |
      | gestor       | 3 días         | Semanal       | Vacío en gráfico | Ausencia de datos  |

  Scenario: Preferencia – superposición de datos de temperatura
    Given que la temperatura afecta la evaporación
    When el usuario activa el filtro "Humedad + Temperatura"
    Then el sistema muestra ambas variables en el mismo eje para facilitar el análisis.

    Examples:

      | tipo_usuario | filtro_activo          | variables_eje       | objetivo_analisis |
      | gestor       | Humedad + Temperatura  | Humedad % / Temp °C | Evaporación       |
      | gestor       | Humedad + Temperatura  | Humedad % / Temp °C | Evaporación       |

  Scenario: Unhappy – error de lectura
    Given que un sensor falló y reporta "150% de humedad"
    When el sistema procesa el dato
    Then el sistema ignora ese pico en el gráfico y marca la lectura como "Anomalía técnica".

    Examples:

      | tipo_usuario | lectura_anomala | estado_pico | etiqueta_sistema |
      | gestor       | 150% Humedad    | Ignorado    | Anomalía técnica |
      | gestor       | 200% Humedad    | Ignorado    | Anomalía técnica |
