Feature: US18 - Solicitud de asistencia técnica especializada a través del plan de suscripción
  Como gestor agrícola
  Quiero solicitar soporte técnico directamente desde la plataforma cuando la IA detecte una plaga compleja
  Para recibir asesoría de un agrónomo certificado.

  Scenario: Happy path – envío de ticket de soporte
    Given que la IA arroja un diagnóstico de "Plaga Desconocida"
    When el usuario presiona "Consultar Especialista"
    Then el sistema crea un ticket adjuntando la foto, ubicación y datos de sensores automáticamente.

    Examples:

      | tipo_usuario | diagnostico_ia   | boton_interfaz       | id_ticket_generado |
      | gestor       | Plaga Desconocida| Consultar Especialista| TCK-9941           |
      | gestor       | Plaga Desconocida| Consultar Especialista| TCK-9942           |

  Scenario: Unhappy – falta de datos adjuntos obligatorios
    Given que el usuario intenta enviar una consulta sin fotos de evidencia
    When presiona "Enviar"
    Then el sistema solicita capturar al menos una imagen para validar la consulta técnica.

    Examples:

      | tipo_usuario | imagenes_cargadas | mensaje_error                                    |
      | gestor       | 0                 | Capture al menos una imagen para validar la consulta|
      | gestor       | Ninguna           | Capture al menos una imagen para validar la consulta|

  Scenario: Alt – chat en vivo con asesor
    Given que el usuario cuenta con un plan "Premium"
    When inicia una consulta
    Then el sistema habilita un chat en tiempo real con un agrónomo disponible en la plataforma.

    Examples:

      | tipo_usuario | plan_suscripcion | interfaz_salida | asesor_asignado |
      | gestor       | Premium          | Chat en vivo    | Ing. J. Huamán  |
      | gestor       | Premium          | Chat en vivo    | Ing. M. Rosales |

  Scenario: Preferencia – selección de horario de llamada
    Given que el usuario está ocupado en campo
    When registra la consulta
    Then el sistema le permite elegir un rango horario para recibir una llamada de retorno del soporte técnico.

    Examples:

      | tipo_usuario | rango_seleccionado | canal_soporte      |
      | gestor       | 14:00 - 16:00      | Llamada de retorno |
      | gestor       | 09:00 - 11:00      | Llamada de retorno |

  Scenario: Unhappy – servicio de soporte fuera de horario
    Given que el usuario intenta contactar al soporte en día feriado o noche
    When envía la solicitud
    Then el sistema informa que su consulta será atendida en el primer turno hábil disponible.

    Examples:

      | tipo_usuario | hora_solicitud | dia_solicitud | mensaje_informativo                            |
      | gestor       | 23:45          | Laborable     | Su consulta será atendida en el primer turno hábil|
      | gestor       | 14:00          | Domingo       | Su consulta será atendida en el primer turno hábil|
