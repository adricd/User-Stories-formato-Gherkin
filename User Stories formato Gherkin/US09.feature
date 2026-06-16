Feature: US09 - Visualización de estado de batería de dispositivos IoT
  Como supervisor de mantenimiento
  Quiero ver el nivel de carga de los sensores en campo
  Para planificar el cambio de baterías y evitar la pérdida de datos.

  Scenario: Happy path – indicador de carga
    Given que el usuario accede al listado de dispositivos
    When visualiza un sensor
    Then el sistema muestra un icono de batería con el porcentaje restante.

    Examples:

      | tipo_usuario              | listado_vista | id_sensor | icono_visible | porcentaje_restante |
      | supervisor_mantenimiento  | Dispositivos  | SN-IOT-01 | Batería       | 85%                 |
      | supervisor_mantenimiento  | Dispositivos  | SN-IOT-02 | Batería       | 62%                 |

  Scenario: Alerta de bateria crítica
    Given que un sensor tiene menos del 10% de carga
    When el sistema procesa el dato
    Then envía una alerta roja al dashboard y una notificación al móvil del supervisor.

    Examples:

      | tipo_usuario              | carga_sensor | color_alerta | notificacion_movil        |
      | supervisor_mantenimiento  | 8%           | Roja         | Alerta: Batería crítica US09|
      | supervisor_mantenimiento  | 4%           | Roja         | Alerta: Batería crítica US09|

  Scenario: Alt – estimación de tiempo restante
    Given que el consumo de energía es constante
    When el usuario pulsa sobre la batería
    Then el sistema muestra una estimación de cuántos días de autonomía quedan.

    Examples:

      | tipo_usuario              | id_sensor | accion_pulsar   | estimacion_autonomia |
      | supervisor_mantenimiento  | SN-IOT-01 | Click en icono  | 14 días restantes    |
      | supervisor_mantenimiento  | SN-IOT-02 | Click en icono  | 5 días restantes     |

  Scenario: Preferencia – ordenar por nivel de energía
    Given que hay muchos sensores
    When el usuario aplica el filtro "Batería Baja"
    Then el sistema reordena la lista mostrando primero los dispositivos que requieren atención urgente.

    Examples:

      | tipo_usuario              | filtro_aplicado | orden_lista             | dispositivo_superior |
      | supervisor_mantenimiento  | Batería Baja    | Ascendente por energía  | SN-IOT-04 (Batería 4%)|
      | supervisor_mantenimiento  | Batería Baja    | Ascendente por energía  | SN-IOT-09 (Batería 6%)|

  Scenario: Unhappy – datos de energía obsoletos
    Given que el sensor no se comunica hace 24 horas
    When el usuario ve el nivel de batería
    Then el sistema muestra el icono en gris indicando "Última lectura hace 1 día".

    Examples:

      | tipo_usuario              | ultima_conexion | color_icono | mensaje_texto               |
      | supervisor_mantenimiento  | Hace 25 horas   | Gris        | Última lectura hace 1 día   |
      | supervisor_mantenimiento  | Hace 30 horas   | Gris        | Última lectura hace 1 día   |
