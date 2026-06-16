Feature: US16 - Programación de mantenimiento preventivo de sensores
  Como supervisor de mantenimiento
  Quiero programar fechas de revisión técnica para los dispositivos IoT en el sistema
  Para asegurar que la recolección de datos no se interrumpa por fallos de hardware evitables.

  Scenario: Happy path – programación de mantenimiento exitosa
    Given que el supervisor selecciona un grupo de sensores
    When ingresa la fecha de mantenimiento y el técnico responsable
    Then el sistema registra la cita y la añade al calendario de actividades del equipo técnico.

    Examples:

      | tipo_usuario             | grupo_sensado | fecha_programada | tecnico_asignado | calendario_estado |
      | supervisor_mantenimiento | Bloque Norte  | 20/07/2026       | Carlos Mendoza   | Cita Añadida      |
      | supervisor_mantenimiento | Bloque Sur    | 25/07/2026       | Andrés Castro    | Cita Añadida      |

  Scenario: Unhappy – fecha de mantenimiento en el pasado
    Given que el usuario ingresó por error una fecha anterior a la actual
    When intenta guardar la programación
    Then el sistema muestra el mensaje "La fecha de mantenimiento debe ser futura" y bloquea la acción.

    Examples:

      | tipo_usuario             | fecha_erronea | mensaje_sistema                           | estado_guardado |
      | supervisor_mantenimiento | 10/05/2026    | La fecha de mantenimiento debe ser futura | Bloqueado       |
      | supervisor_mantenimiento | 01/01/2026    | La fecha de mantenimiento debe ser futura | Bloqueado       |

  Scenario: Preferencia – notificación de recordatorio técnica
    Given que el supervisor desea estar preparado
    When configura una alerta de "3 días antes"
    Then el sistema envía un documento de recordatorio automático al correo del técnico asignado antes de la fecha programada.

    Examples:

      | tipo_usuario             | configuracion_alerta | tiempo_aviso | correo_destino          |
      | supervisor_mantenimiento | Recordatorio Técnico | 3 días antes | c.mendoza@agrosmart.com |
      | supervisor_mantenimiento | Recordatorio Técnico | 3 días antes | a.castro@agrosmart.com  |

  Scenario: Alt – reprogramación por condiciones climáticas
    Given que se pronostica lluvia intensa el día del mantenimiento
    When el supervisor selecciona "Posponer"
    Then el sistema permite mover todas las citas del día a la siguiente fecha disponible con un solo clic.

    Examples:

      | tipo_usuario             | pronostico_clima | boton_accion | nuevas_citas_estado        |
      | supervisor_mantenimiento | Lluvia Intensa   | Posponer     | Movidas a fecha disponible |
      | supervisor_mantenimiento | Tormenta         | Posponer     | Movidas a fecha disponible |

  Scenario: Unhappy – sensor en estado crítico ignorado
    Given que un sensor reporta una falla grave hoy
    When el usuario intenta programar un mantenimiento para dentro de un mes
    Then el sistema sugiere adelantar la revisión debido al estado actual del hardware.

    Examples:

      | tipo_usuario             | falla_detectada   | fecha_propuesta | sugerencia_sistema     |
      | supervisor_mantenimiento | Cortocircuito     | En 30 días      | Adelantar revisión hoy |
      | supervisor_mantenimiento | Descalibrado Crít | En 45 días      | Adelantar revisión hoy |
