Feature: US47 - Elegir plan durante el registro
  Como nuevo usuario
  Quiero seleccionar un plan de suscripción (Básico, Pro o Premium) al momento de crear mi cuenta
  Para comenzar con las funcionalidades adecuadas a mi operación agrícola.

  Scenario: Happy path – selección y registro exitoso
    Given que el usuario completa sus datos personales
    When elige el plan Pro y presiona "Registrarse"
    Then el sistema crea la cuenta y redirige al dashboard con las funciones del plan seleccionado.

    Examples:

      | tipo_usuario | plan_elegido | vista_inicial |
      | nuevo_usuario| Pro          | Dashboard Pro |
      | nuevo_usuario| Pro          | Dashboard Pro |

  Scenario: Unhappy – sin selección de plan
    Given que el usuario intenta continuar sin elegir un plan
    When presiona "Registrarse"
    Then el sistema resalta la opción de planes y solicita una selección.

    Examples:

      | tipo_usuario | advertencia_visual   |
      | nuevo_usuario| Parpadeo caja planes |
      | nuevo_usuario| Texto: Escoja un plan|

  Scenario: Preferencia – plan gratuito por defecto
    Given que el usuario no elige explícitamente un plan de pago
    When completa el registro
    Then el sistema asigna automáticamente el plan Básico (gratuito).

    Examples:

      | tipo_usuario | plan_por_defecto |
      | nuevo_usuario| Básico           |
      | nuevo_usuario| Básico           |
