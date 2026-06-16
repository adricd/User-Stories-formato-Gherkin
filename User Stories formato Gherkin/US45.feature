Feature: US45 - Recibir resumen semanal por correo electrónico
  Como gestor
  Quiero recibir alertas por email semanal de ROI proyectado, rendimiento de histórico y utilidades
  Para seguimiento sin abrir la app diariamente.

  Scenario: Happy Path
    Given que el usuario selecciona recibir alertas y resúmenes por correo electrónico en el apartado de ajustes de cuenta
    When llega el lunes a las 8 a.m.
    Then el sistema generará un documento con el resumen financiero y lo enviará al usuario.

    Examples:

      | tipo_usuario | correo_usuario       | asunto_email                  |
      | gestor       | jese.gutierrez@upc.pe| AgroSmart: Tu Resumen Semanal |
      | gestor       | scarlet.rivera@upc.pe| AgroSmart: Tu Resumen Semanal |

  Scenario: Unhappy path
    Given que el sistema no encuentra suficientes datos financieros
    When llega el lunes a las 8 a.m.
    Then el sistema enviará un correo con el mensaje: “Sin datos suficientes para generar un resumen semanal”.

    Examples:

      | tipo_usuario | correo_usuario       | estado_datos   |
      | gestor       | jese.gutierrez@upc.pe| Cero ingresos  |
      | gestor       | scarlet.rivera@upc.pe| Faltan costos  |
