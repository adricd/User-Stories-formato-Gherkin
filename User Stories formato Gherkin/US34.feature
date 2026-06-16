Feature: US34 - Registro de sensores IoT
  Como agricultor
  Quiero registrar sensores IoT asociados a mis cultivos
  Para monitorear variables ambientales y mejorar el control agrícola.

  Scenario: Happy path
    Given que el usuario ingresa correctamente los datos del sensor
    When selecciona “Registrar sensor”
    Then el sistema almacena el dispositivo y lo asocia al cultivo correspondiente.

    Examples:

      | tipo_usuario | id_sensor | tipo_sensor  | cultivo_asociado |
      | agricultor   | SN-IOT-01 | Humedad      | Lote Quinua      |
      | agricultor   | SN-IOT-02 | Temperatura  | Lote Espárrago   |

  Scenario: Unhappy - datos incompletos
    Given que existen campos obligatorios vacíos
    When el usuario intenta registrar el sensor
    Then el sistema impide el registro y muestra los campos faltantes.

    Examples:

      | tipo_usuario | campos_vacios   |
      | agricultor   | Código de serie |
      | agricultor   | Tipo de sensor  |

  Scenario: Validación de sensor duplicado
    Given que el sensor ya se encuentra registrado
    When el usuario intenta agregarlo nuevamente
    Then el sistema muestra un mensaje indicando que el dispositivo ya existe.

    Examples:

      | tipo_usuario | id_sensor | mensaje_sistema                   |
      | agricultor   | SN-IOT-01 | El código de sensor ya está en uso|
      | agricultor   | SN-IOT-02 | El dispositivo ya fue registrado   |