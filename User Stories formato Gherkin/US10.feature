Feature: US10 - Reconocimiento de plagas mediante Inteligencia Artificial
  Como supervisor de campo
  Quiero capturar una fotografía de un cultivo afectado para que la IA identifique la plaga o enfermedad
  Permitiéndole actuar de forma inmediata.

  Scenario: Happy path – identificación exitosa
    Given que el usuario captura una imagen clara de la hoja afectada
    When la aplicación procesa la fotografía
    Then el sistema devuelve el nombre de la plaga y el nivel de severidad detectado.

    Examples:

      | tipo_usuario     | estado_imagen | plaga_identificada | nivel_severidad |
      | supervisor_campo | Clara         | Arañita Roja       | Alto            |
      | supervisor_campo | Clara         | Oídium             | Moderado        |

  Scenario: Unhappy – imagen de baja calidad
    Given que la fotografía está borrosa o tiene poca iluminación
    When el usuario intenta realizar el diagnóstico
    Then el sistema muestra un mensaje de error solicitar una nueva captura con mejor luz.

    Examples:

      | tipo_usuario     | defecto_foto | mensaje_error                                    |
      | supervisor_campo | Borrosa      | Imagen inválida. Realizar nueva captura con luz. |
      | supervisor_campo | Oscura       | Imagen inválida. Realizar nueva captura con luz. |

  Scenario: Alt – selección de imagen desde galería
    Given que el supervisor tomó la foto previamente fuera de la app
    When selecciona la opción "Subir desde galería"
    Then el sistema analiza el archivo almacenado y entrega el diagnóstico correspondiente.

    Examples:

      | tipo_usuario     | origen_archivo | formato_foto | plaga_salida      |
      | supervisor_campo | Galería Móvil  | IMG_4011.jpg | Mosca de la fruta |
      | supervisor_campo | Galería Móvil  | PHOTO_99.png | Trip del cultivo  |

  Scenario: Preferencia – historial de capturas por parcela
    Given que el usuario desea ver la evolución de un brote
    When accede al "Historial de IA"
    Then el sistema muestra una línea de tiempo con todas las fotos analizadas en esa parcela específica.

    Examples:

      | tipo_usuario     | id_parcela | seccion_clic | elemento_visual |
      | supervisor_campo | Parcela A  | Historial IA | Línea de tiempo |
      | supervisor_campo | Parcela C  | Historial IA | Línea de tiempo |

  Scenario: Unhappy – plaga no reconocida en la base de datos
    Given que la enfermedad detectada es nueva o atípica
    When la IA no logra una coincidencia superior al 70%
    Then el sistema sugiere contactar a un especialista a través del plan de suscripción y guarda la imagen para entrenamiento futuro del modelo.

    Examples:

      | tipo_usuario     | nivel_coincidencia | mensaje_sugerencia       | base_datos_estado |
      | supervisor_campo | 54%                | Contactar a especialista | Imagen guardada   |
      | supervisor_campo | 32%                | Contactar a especialista | Imagen guardada   |
