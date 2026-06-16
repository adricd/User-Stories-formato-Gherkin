
Feature: US14 - Control de inventario de insumos agrícolas
  Como gestor agrícola
  Quiero registrar la entrada y salida de fertilizantes y pesticidas en el sistema
  Para evitar desabastecimientos y controlar los costos de insumos por campaña.

  Scenario: Happy path – registro de compra de insumos
    Given que el gestor recibe un nuevo lote de fertilizantes
    When ingresa la cantidad, marca y precio unitario
    Then el sistema actualiza el stock disponible y recalcula el valor del inventario.

    Examples:

      | tipo_usuario | insumo_nombre  | cantidad | marca     | precio_unitario | stock_total |
      | gestor       | Nitrato Amonio | 500 kg   | AgroFert  | S/. 4.50        | 500 kg      |
      | gestor       | Sulfato Potasio| 200 kg   | EcoGrow   | S/. 6.20        | 200 kg      |

  Scenario: Unhappy – salida de stock superior al existente
    Given que un operario solicita 50kg de insumo pero solo hay 30kg en el sistema
    When se intenta registrar la salida
    Then el sistema muestra el error "Stock insuficiente" y bloquea la transacción.

    Examples:

      | tipo_usuario | insumo_nombre  | cantidad_solicitada | stock_actual | mensaje_error      |
      | gestor       | Nitrato Amonio | 50 kg               | 30 kg        | Stock insuficiente |
      | gestor       | Sulfato Potasio| 100 kg              | 15 kg        | Stock insuficiente |

  Scenario: Preferencia – alerta de stock mínimo personalizado
    Given que el usuario desea evitar quiebres de stock
    When configura un umbral de 10 unidades
    Then el sistema envía una notificación automática cuando el inventario baja de ese nivel.

    Examples:

      | tipo_usuario | insumo_nombre | umbral_configurado | stock_actual | notificacion_estado |
      | gestor       | Insecticida X | 10 bolsas          | 9 bolsas     | Enviada             |
      | gestor       | FertiLiquido  | 10 galones         | 8 galones    | Enviada             |

  Scenario: Unhappy – producto con fecha de caducidad vencida
    Given que un insumo ha superado su fecha de expiración
    When se intenta asignar a una tarea de campo
    Then el sistema emite una alerta crítica recomendando no aplicar el producto.

    Examples:

      | tipo_usuario | insumo_nombre | fecha_expiracion | tarea_campo | alerta_tipo |
      | gestor       | Pesticida Y   | 10/05/2026       | Fumigación  | Crítica     |
      | gestor       | Abono Organ   | 01/01/2026       | Nutrición   | Crítica     |
