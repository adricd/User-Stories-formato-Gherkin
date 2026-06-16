Feature: US46 - Edición de observaciones fitosanitarias registradas
  Como supervisor
  Quiero editar observaciones fitosanitarias registradas
  Para corregir datos inexactos sin necesidad de crear nuevos registros duplicados y manteniendo la integridad del historial del cultivo.

  Scenario: Happy path - edición correcta
    Given que el usuario editó correctamente la observación manual
    When guarda los cambios
    Then el sistema guardará exitosamente el cambio realizado.

    Examples:

      | tipo_usuario | id_observacion | cambio_realizado             |
      | supervisor   | OBS-501        | Corregido nivel: hongo leve   |
      | supervisor   | OBS-502        | Cambiado tipo de plaga detectada|

  Scenario: Unhappy path - edición fallida
    Given que el usuario no ingresó una casilla obligatoria
    When presionó modificar observación
    Then el sistema mostrará un mensaje de error.

    Examples:

      | tipo_usuario | casilla_vacia       | mensaje_error              |
      | supervisor   | Descripción técnica | El campo no puede estar vacío|
      | supervisor   | Autor del reporte   | Registro requiere un firmante|
