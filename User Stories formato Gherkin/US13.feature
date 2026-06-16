Feature: US13 - Recepción de alertas climáticas preventivas
  Como agricultor
  Quiero recibir notificaciones sobre cambios bruscos de clima (heladas, lluvias intensas)
  Para implementar medidas de protección en mis cultivos de forma oportuna.

  Scenario: Happy path – notificación de alerta climática
    Given que el sistema detecta un pronóstico de helada para la zona
    When se valida el riesgo
    Then el sistema envía una alerta push inmediata con recomendaciones de acción.

    Examples:

      | tipo_usuario | zona_riesgo | riesgo_detectado | tipo_notificacion | recomendaciones_accion |
      | agricultor   | Ica Valle   | Helada (-2°C)    | Alerta Push       | Activar mantas térmicas|
      | agricultor   | Trujillo    | Lluvia Intensa   | Alerta Push       | Revisar canales drenaje|

  Scenario: Unhappy – alerta recibida con retraso por red
    Given que la conexión del usuario falló durante horas
    When el móvil recupera señal
    Then el sistema muestra la alerta con una etiqueta de "Hace X horas" para indicar la urgencia.

    Examples:

      | tipo_usuario | horas_desconectado | etiqueta_tiempo | nivel_urgencia |
      | agricultor   | 4 horas            | Hace 4 horas    | Crítico        |
      | agricultor   | 12 horas           | Hace 12 horas   | Crítico        |

  Scenario: Preferencia – configuración de canales de alerta
    Given que el usuario no siempre ve las apps
    When configura sus preferencias
    Then el sistema permite activar que las alertas críticas también lleguen vía correo electrónico.

    Examples:

      | tipo_usuario | configuracion_ajuste | canal_adicional | estado_ajuste |
      | agricultor   | Alertas Críticas     | Email           | Activado      |
      | agricultor   | Alertas Críticas     | Email           | Activado      |

  Scenario: Alt – visualización de radar meteorológico local
    Given que el usuario ve nubes sospechosas
    When accede al módulo de clima
    Then el sistema muestra un mapa de radar en tiempo real con la trayectoria de las lluvias.

    Examples:

      | tipo_usuario | seccion_clic | elemento_visual | datos_tiempo_real |
      | agricultor   | Clima Local  | Mapa de radar   | Trayectoria nube  |
      | agricultor   | Clima Local  | Mapa de radar   | Trayectoria nube  |

  Scenario: Unhappy – desactivación accidental de notificaciones
    Given que el usuario bloqueó los permisos de la app en su móvil
    When el sistema detecta una alerta crítica
    Then muestra un aviso interno prominente al abrir la aplicación advirtiendo.

    Examples:

      | tipo_usuario | permiso_movil | accion_abrir     | aviso_pantalla               |
      | agricultor   | Bloqueado     | Abrir AgroSmart  | Permisos desactivados. Alerta|
      | agricultor   | Denegado      | Abrir AgroSmart  | Permisos desactivados. Alerta|
