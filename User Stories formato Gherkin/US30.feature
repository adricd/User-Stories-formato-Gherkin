Feature: US30 - Registro fotográfico del estado del cultivo
  Como agricultor
  Quiero tomar fotografías de mis cultivos desde la aplicación
  Para llevar un seguimiento visual de su crecimiento y detectar posibles anomalías.

  Scenario: Happy path
    Given que el dispositivo cuenta con acceso a la cámara
    When el usuario captura una fotografía y selecciona guardar
    Then el sistema almacena la imagen correctamente en el historial del cultivo.

    Examples:

      | tipo_usuario | imagen             |
      | agricultor   | foto_quinua_01.jpg |
      | agricultor   | hoja_enferma.png   |

  Scenario: Unhappy - permisos denegados
    Given que el usuario no otorgó permisos de cámara
    When intenta tomar una fotografía
    Then el sistema muestra un mensaje solicitando habilitar los permisos.

    Examples:

      | tipo_usuario | permiso      |
      | agricultor   | CAMERA_DENIED|
      | agricultor   | BLOCKED      |
