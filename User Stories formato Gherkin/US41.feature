Feature: US41 - Modificación de insumos de inventario
  Como agricultor
  Quiero modificar la información de los insumos registrados en el inventario
  Para mantener actualizados los recursos disponibles.

  Scenario: Happy path
    Given que el usuario edita correctamente la información del insumo
    When selecciona “Guardar cambios”
    Then el sistema actualiza los datos exitosamente.

    Examples:

      | tipo_usuario | id_insumo | parametro_cambiado | nuevo_valor |
      | agricultor   | INS-09    | Proveedor          | FertiPeru   |
      | agricultor   | INS-12    | Ubicación Almacén  | Silo B      |

  Scenario: Unhappy - datos inválidos
    Given que el usuario ingresa valores incorrectos o vacíos
    When intenta guardar los cambios
    Then el sistema muestra mensajes de validación y evita la actualización.

    Examples:

      | tipo_usuario | valor_incorrecto | campo_afectado   |
      | agricultor   | -50              | Cantidad Stock   |
      | agricultor   | [vacío]          | Nombre Insumo    |

  Scenario: Actualización de stock
    Given que el usuario modifies la cantidad disponible de un insumo
    When guarda los cambios
    Then el sistema actualiza automáticamente el stock mostrado en el inventario.

    Examples:

      | tipo_usuario | cantidad_anterior | cantidad_nueva | insumo       |
      | agricultor   | 100 kg            | 250 kg         | Nitrato      |
      | agricultor   | 20 L              | 5 L            | Pesticida X  |
