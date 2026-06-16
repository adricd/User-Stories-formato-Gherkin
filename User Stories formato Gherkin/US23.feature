Feature: US23 - Registro fotográfico de evidencia
  Como operario de campo
  Quiero adjuntar fotografías durante el registro de cultivos
  Para dejar evidencia visual del estado del terreno.

  Scenario: Happy path - registro de evidencias
    Given que el usuario completa el formulario
    When adjunta imágenes y registra el cultivo
    Then el sistema guarda las fotos junto al reporte.

    Examples:

      | tipo_usuario | cultivo_lote | imagen_adjunta     | estado_reporte  |
      | operario     | Lote Norte   | evidencia_suelo.jpg| Guardado con foto|
      | operario     | Lote Sur     | brote_verde.png    | Guardado con foto|

  Scenario: Alt — selección desde galería
    Given que la imagen ya existe en el dispositivo
    When el usuario selecciona “Galería”
    Then el sistema permite adjuntar archivos existentes.

    Examples:

      | tipo_usuario | origen_archivo | foto_seleccionada | estado_carga |
      | operario     | Galería        | DCIM_001.jpg      | Adjuntado    |
      | operario     | Galería        | PHOTO_REPORTE.png | Adjuntado    |

  Scenario: Unhappy — formato inválido
    Given que el usuario selecciona un archivo no compatible
    When intenta subirlo
    Then el sistema muestra un mensaje de formato no permitido.

    Examples:

      | tipo_usuario | archivo_invalido  | formato_detectado | mensaje_sistema                   |
      | operario     | documento_lote.pdf| PDF               | Formato no permitido (.jpg/.png)  |
      | operario     | audio_nota.mp3    | MP3               | Formato no permitido (.jpg/.png)  |
