Feature: US21 - Visualización de resumen climático diario
  Como agricultor
  Quiero visualizar un resumen rápido del clima actual en la pantalla principal
  Para anticipar riesgos en mis cultivos.

  Scenario: Happy path - visualización de parámetros
    Given que existen datos meteorológicos disponibles
    When el usuario abre el dashboard
    Then el sistema muestra temperatura, humedad y probabilidad de lluvia.

    Examples:

      | tipo_usuario | datos_clima | temperatura_vista | humedad_vista | lluvia_probabilidad |
      | agricultor   | Disponibles | 22°C              | 60%           | 15%                 |
      | agricultor   | Disponibles | 14°C              | 85%           | 90%                 |

  Scenario: Unhappy - clima no disponible
    Given que el servicio meteorológico no responde
    When el usuario abre la app
    Then el sistema muestra la última actualización disponible.

    Examples:

      | tipo_usuario | estado_servicio | texto_interfaz       | fecha_datos  |
      | agricultor   | HTTP Error 503  | Última actualización | Hace 2 horas |
      | agricultor   | Timeout         | Última actualización | Hace 4 horas |

  Scenario: Preferencia - unidad de temperatura
    Given que el usuario prefiere Fahrenheit
    When cambia la configuración climática
    Then el sistema convierte automáticamente las temperaturas

    Examples:

      | tipo_usuario | unidad_seleccionada | valor_celsius | valor_fahrenheit |
      | agricultor   | Fahrenheit          | 20°C          | 68°F             |
      | agricultor   | Fahrenheit          | 10°C          | 50°F             |
