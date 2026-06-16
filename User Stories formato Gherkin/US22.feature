Feature: US22 - Visualización de alertas prioritarias
  Como supervisor agrícola
  Quiero visualizar alertas organizadas por prioridad
  Para actuar rápidamente ante problemas críticos.

  Scenario: Happy path - muestra de alertas críticas
    Given que existen múltiples alertas
    When el usuario entra al dashboard
    Then el sistema ordena primero las alertas críticas.

    Examples:

      | tipo_usuario     | total_alertas | orden_superior  | nivel_prioridad |
      | supervisor_campo | 8             | Plaga Detectada | Crítica         |
      | supervisor_campo | 5             | Sensor Offline  | Crítica         |

  Scenario: Unhappy — alerta vencida
    Given que una alerta ya fue atendida
    When el usuario intenta abrirla nuevamente
    Then el sistema la marca como resuelta.

    Examples:

      | tipo_usuario     | id_alerta | estado_atendido | etiqueta_final |
      | supervisor_campo | AL-102    | Sí              | Resuelta       |
      | supervisor_campo | AL-109    | Sí              | Resuelta       |