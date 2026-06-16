Feature: US37 - Visualizar detalles de plan actual
  Como usuario
  Quiero visualizar los detalles de mi plan actual
  Para conocer los beneficios y funcionalidades disponibles en mi suscripción.

  Scenario: Happy path
    Given que el usuario posee una suscripción activa
    When accede a la sección “Tu Plan”
    Then el sistema muestra el nombre y beneficios del plan contratado.

    Examples:

      | tipo_usuario | plan_actual  | beneficios_mostrados             |
      | usuario      | Básico       | Monitoreo esencial, alertas clima|
      | usuario      | Profesional  | Reportes avanzados, finanzas     |

  Scenario: Unhappy - información no disponible
    Given que existe un error al recuperar la información del plan
    When el usuario abre la sección
    Then el sistema muestra un mensaje de error temporal.

    Examples:

      | tipo_usuario | error             | mensaje_alerta               |
      | usuario      | Servicio Caído    | No se pudo obtener el plan   |
      | usuario      | Error de Token    | Sesión expirada, reintente   |

  Scenario: Alt - Identificación del plan activo
    Given que existen varios planes disponibles
    When el usuario visualiza la sección de planes
    Then el sistema resalta visualmente el plan actual.

    Examples:

      | tipo_usuario | estilo_resaltado |
      | usuario      | Borde Verde      |
      | usuario      | Fondo Sombreado  |
