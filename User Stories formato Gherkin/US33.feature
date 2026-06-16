Feature: US33 - Visualizar fotografías previas
  Como agricultor
  Quiero visualizar fotografías anteriores del cultivo
  Para realizar comparaciones visuales.

  Scenario: Happy Path — Visualización correcta
    Given a que en el sistema existen fotografías almacenadas
    When el usuario accede al historial
    Then el sistema debe mostrar las imágenes registradas.

    Examples:

      | tipo_usuario | fotos_almacenadas | lote_cultivo |
      | agricultor   | 5                 | Lote Norte   |
      | agricultor   | 12                | Lote Sur     |

  Scenario: Unhappy Path — Error de carga
    Given a que el sistema falla al recuperar las imágenes
    When el usuario abre the historial
    Then el sistema debe mostrar un mensaje de error.

    Examples:

      | tipo_usuario | error             | codigo_error |
      | agricultor   | Timeout de AWS    | 504          |
      | agricultor   | Base de datos caida| 500          |

  Scenario: Unhappy Path — No existen fotografías previas
    Given a que el usuario no ha cargado previamente ninguna imagen
    When el usuario abre el historial
    Then el sistema debe mostrar un mensaje: “Deberá agregar fotos manualmente de ciclos pasados”.

    Examples:

      | tipo_usuario | estado_historial  |
      | agricultor   | Vacío             |
      | agricultor   | Sin registros     |
