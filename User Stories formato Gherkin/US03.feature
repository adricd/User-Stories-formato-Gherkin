Feature: US03 - Visualización de retorno de inversión en tiempo real
  Como gestor agrícola
  Quiero visualizar un indicador de retorno de inversión en mi dashboard
  Para tomar decisiones financieras basadas en la rentabilidad actual.

  Scenario: Happy path - cálculo automático de retorno de inversión
    Given que existen datos de inversión e ingresos cargados
    When el gestor entra a la interfaz
    Then el sistema muestra el porcentaje de retorno de inversión en tiempo real utilizando la fuente de texto Roca Two.

    Examples:

      | tipo_usuario | inversion_actual | ingresos_actuales | porcentaje_roi_visible | fuente_tipografia |
      | gestor       | 50000            | 75000             | 50%                    | Roca Two          |
      | gestor       | 20000            | 30000             | 50%                    | Roca Two          |

  Scenario: Unhappy - falta de datos para cálculo
    Given que es el inicio de campaña y no hay ventas registradas
    When el gestor visualiza el retorno de inversión
    Then el sistema muestra el mensaje: “Faltan datos para la proyección”.

    Examples:

      | tipo_usuario | ventas_registradas | mensaje_sistema                |
      | gestor       | 0                  | Faltan datos para la proyección|
      | gestor       | Ninguna            | Faltan datos para la proyección|

  Scenario: Preferencia - configuration de moneda
    Given que el usuario prefiere visualizar sus finanzas en dólares
    When selecciona “USD” en ajustes de cuenta
    Then el sistema convierte automáticamente los valores de la interfaz usando el tipo de cambio.

    Examples:

      | tipo_usuario | moneda_seleccionada | tipo_cambio | valor_convertido |
      | gestor       | USD                 | 3.75        | $13,333.33       |
      | gestor       | USD                 | 3.75        | $8,000.00        |

  Scenario: Unhappy - error en sincronización de datos
    Given un fallo de conexión con la base de datos financiera
    When el sistema intenta calcular el retorno de inversión
    Then notifica que el valor mostrado es el de la última sincronización exitosa.

    Examples:

      | tipo_usuario | estado_conexion     | ultima_sincronizacion_exitosa |
      | gestor       | Fallo Base de Datos | Hace 2 horas                  |
      | gestor       | Base offline        | Hace 1 día                    |
