Feature: US01 - Registro de nuevo usuario agrícola
  Como nuevo usuario interesado en tecnificar mi gestión
  Quiero registrarme ingresando mis datos personales
  Para identificarme correctamente.

  Scenario: Happy path - registro válido
    Given que el usuario es nuevo
    When complete los campos requeridos con datos válidos y seleccione su rol
    Then el sistema crea la cuenta y muestra la pantalla de bienvenida.

    Examples:

      | tipo_usuario  | correo_ingresado      | rol_seleccionado | pantalla_destino     |
      | nuevo_usuario | carmen.lucas@upc.pe   | Agricultor       | Bienvenida_Dashboard |
      | nuevo_usuario | roberto.vega@upc.pe   | Gestor           | Bienvenida_Dashboard |

  Scenario: Unhappy - correo ya creado
    Given que el correo electrónico ya existe en el sistema
    When intenta registrarse
    Then el sistema muestra el mensaje “Este correo ya está en uso” y no crea la cuenta.

    Examples:

      | tipo_usuario  | correo_duplicado      | mensaje_sistema               |
      | nuevo_usuario | diana.calixto@upc.pe  | Este correo ya está en uso    |
      | nuevo_usuario | marcelo.liendo@upc.pe | Este correo ya está en uso    |

  Scenario: Unhappy - contraseña debil
    Given que la contraseña no cumple con los requisitos de seguridad
    When envía el formulario
    Then el sistema indica los parámetros faltantes y bloquea el registro.

    Examples:

      | tipo_usuario  | clave_debil           | parametro_faltante           |
      | nuevo_usuario | 12345                 | Mínimo 8 caracteres, 1 mayúscula |
      | nuevo_usuario | abcd                  | Mínimo 8 caracteres, 1 número    |

  Scenario: Preferencia - personalización de marca
    Given que el usuario desea identidad visual
    When sube el logo de su fundo
    Then el sistema reemplaza el logo genérico de la plataforma en los PDF exportables por el del usuario.

    Examples:

      | tipo_usuario  | archivo_logo          | formato_archivo | estado_personalizacion |
      | nuevo_usuario | logo_fundo_ica.png    | PNG             | Logo aplicado a PDF    |
      | nuevo_usuario | marca_agro_norte.jpg  | JPG             | Logo aplicado a PDF    |

  Scenario: Alt - selección de localización
    Given que el usuario está en el terreno
    When selecciona el estado o provincia
    Then el sistema autocompleta las coordenadas y la localización de fundo en el perfil.

    Examples:

      | tipo_usuario  | provincia_elegida     | coordenadas_autocompletadas |
      | nuevo_usuario | Ica                   | -14.0639, -75.7292          |
      | nuevo_usuario | Trujillo              | -8.1116, -79.0287           |
