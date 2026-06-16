Feature: US07 - Registro de parcelas y tipo de cultivo
  Como gestor agrícola
  Quiero registrar cada una de mis parcelas indicando el tipo de cultivo y extensión
  Para organizar el monitoreo individualizado en la plataforma.

  Scenario: Happy path – registro exitoso
    Given que el gestor ingresa el nombre de la parcela, hectáreas y tipo de fruto
    When presiona "Guardar"
    Then el sistema crea la parcela y la muestra en el listado principal.

    Examples:

      | tipo_usuario | nombre_parcela | hectareas | tipo_fruto | listado_pantalla |
      | gestor       | Lote Norte 01  | 15.5      | Arándano   | Listado Principal|
      | gestor       | Sector Sur B   | 8.2       | Uva        | Listado Principal|

  Scenario: Unhappy – campo obligatorio vacío
    Given que el usuario no ingresó la extensión en hectáreas
    When intenta guardar
    Then el sistema resalta el campo en rojo y bloquea el registro.

    Examples:

      | tipo_usuario | nombre_parcela | hectareas_vacio | color_resaltado | estado_boton |
      | gestor       | Lote Norte 01  | [vacío]         | Rojo            | Bloqueado    |
      | gestor       | Sector Sur B   | [vacío]         | Rojo            | Bloqueado    |

  Scenario: Alt – dibujo en mapa
    Given que el usuario prefiere precisión visual
    When selecciona "Dibujar área"
    Then el sistema permite marcar los puntos perimetrales sobre el mapa satelital para calcular el área automáticamente.

    Examples:

      | tipo_usuario | puntos_marcados | mapa_modo  | calculo_automatico |
      | gestor       | 4 puntos        | Satelital  | 12.4 Hectáreas     |
      | gestor       | 6 puntos        | Satelital  | 24.1 Hectáreas     |

  Scenario: Preferencia – asignación de color por cultivo
    Given que el usuario tiene cultivos mixtos
    When registra la parcela
    Then el sistema permite elegir un color de etiqueta para diferenciar visualmente las parcelas de arándanos de las de uva.

    Examples:

      | tipo_usuario | tipo_cultivo | color_etiqueta | vista_interfaz       |
      | gestor       | Arándanos    | Azul           | Distinción Visual    |
      | gestor       | Uva          | Morado         | Distinción Visual    |
