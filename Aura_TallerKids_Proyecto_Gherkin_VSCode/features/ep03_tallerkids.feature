# TallerKids / Aura — Casos de aceptación documentales
 # Los escenarios están pendientes de implementación y ejecución.
Feature: Publicación y mantenimiento de la oferta
  Como equipo Aura
  Queremos especificar resultados observables de la plataforma
  Para comprobar el alcance de las historias de usuario del Product Backlog

  # US10: Acceder como proveedor
  Scenario: AT-US10-01 - Registro e inicio de sesión válidos
    Given que un proveedor no dispone de cuenta y completa los datos obligatorios válidos
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US10-01 | Proveedor P-NUEVO; datos de registro de prueba válidos |
    When envía registro y posteriormente inicia sesión con esas credenciales
    Then la cuenta queda habilitada y se permite acceder al panel del proveedor

  Scenario: AT-US10-02 - Acceso rechazado por credenciales inválidas
    Given que existe una cuenta de proveedor P-01
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US10-02 | P-01 y contraseña deliberadamente incorrecta |
    When se intenta iniciar sesión con contraseña incorrecta
    Then se deniega acceso y el mensaje no divulga credenciales ni información privada

  # US11: Restringir edición a propietarios autorizados
  Scenario: AT-US11-01 - Edición permitida al titular
    Given que P-01 tiene sesión válida y figura como propietario autorizado de TK-ARTE-01
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US11-01 | DT-01, DT-07 |
    When solicita editar TK-ARTE-01
    Then se habilita el formulario de modificación de la ficha autorizada

  Scenario: AT-US11-02 - Edición ajena rechazada
    Given que P-02 tiene sesión activa pero no es titular autorizado de TK-ARTE-01
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US11-02 | P-02; TK-ARTE-01 |
    When intenta editar TK-ARTE-01 mediante interfaz o URL directa
    Then se rechaza la operación y no se guardan cambios en la ficha ajena

  # US12: Crear ficha de taller
  Scenario: AT-US12-01 - Alta de ficha completa en borrador
    Given que P-01 ha iniciado sesión como proveedor
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US12-01 | P-01; ficha «Exploradores de ciencia», edades 9–12, S/ 140, distrito de prueba, horario válido y contacto |
    When ingresa datos válidos de nombre, categoría, edades, ubicación, horarios, precio y contacto y guarda
    Then la nueva ficha se almacena en estado Borrador sin publicarse automáticamente

  Scenario: AT-US12-02 - Validación de obligatorios para publicar
    Given que P-01 está creando una ficha sin algunos campos exigidos
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US12-02 | Ficha sin nombre y sin horario |
    When intenta guardar una ficha como publicable
    Then el sistema indica los campos obligatorios por completar y no permite que una ficha incompleta sea publicada

  # US13: Actualizar datos del taller
  Scenario: AT-US13-01 - Actualización válida de ficha propia
    Given que P-01 tiene permiso de edición de TK-ARTE-01
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US13-01 | DT-01; nuevo precio S/ 130 |
    When cambia precio de S/ 120 a S/ 130 y guarda
    Then los datos actualizados se reflejan en la ficha del taller, sin afectar otras fichas

  Scenario: AT-US13-02 - Error no sobrescribe valores anteriores
    Given que P-01 modifica una ficha con datos ya guardados válidos
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US13-02 | DT-01; precio -10 (dato inválido de prueba) |
    When intenta guardar un precio inválido y un campo obligatorio incorrecto
    Then se informa la validación fallida y se conservan los valores válidos anteriores

  # US14: Publicar u ocultar una ficha
  Scenario: AT-US14-01 - Publicar ficha completa
    Given que P-01 dispone de una ficha en borrador completa y validada
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US14-01 | DT-05 con todos los campos completados |
    When selecciona «Publicar»
    Then la ficha pasa a Publicado y aparece en el catálogo público

  Scenario: AT-US14-02 - Ocultar ficha publicada
    Given que P-01 posee una ficha actualmente publicada
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US14-02 | DT-01; entorno aislado de prueba |
    When selecciona «Ocultar» y confirma
    Then la ficha deja de aparecer en los resultados públicos y queda en estado Oculto

  # US15: Consultar estado de mis talleres
  Scenario: AT-US15-01 - Estados de fichas propias
    Given que P-01 posee fichas en borrador y publicadas
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US15-01 | DT-01, DT-05, DT-07 |
    When abre su panel «Mis talleres»
    Then ve únicamente las fichas bajo su titularidad y el estado de cada una (borrador, publicado u oculto)

  Scenario: AT-US15-02 - Panel vacío de proveedor nuevo
    Given que un proveedor nuevo autenticado no tiene fichas administradas
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US15-02 | P-NUEVO sin fichas |
    When accede a «Mis talleres»
    Then el panel muestra un mensaje de lista vacía y la acción «Crear ficha»

  # US16: Reclamar ficha creada desde fuente pública
  Scenario: AT-US16-01 - Solicitud de reclamación pendiente
    Given que TK-PRE-06 está identificada como precargada y sin titularidad validada
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US16-01 | DT-06; evidencia ficticia de titularidad |
    When P-01 envía solicitud de titularidad con los datos de verificación pedidos
    Then la solicitud queda en estado Pendiente de revisión y no concede edición inmediata

  Scenario: AT-US16-02 - No editar antes de autorización
    Given que P-01 ha solicitado reclamar TK-PRE-06 pero aún no existe aprobación
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US16-02 | DT-06; solicitud pendiente |
    When intenta editar esa ficha
    Then la plataforma bloquea la modificación hasta que se valide su titularidad


  # Escenarios tabulados adicionales para la gestión de proveedores (US12).
  Scenario Outline: US12 conserva una ficha válida en borrador
    Given el proveedor P-01 ha iniciado sesión
    When registra una ficha con los siguientes datos:
      | nombre    | categoria   | edad_min | edad_max | distrito   | precio   | horario  |
      | <nombre>  | <categoria> | <min>    | <max>    | <distrito> | <precio> | <horario>|
    Then la ficha queda guardada en estado Borrador sin publicarse automáticamente
    Examples: fichas válidas
      | nombre                   | categoria | min | max | distrito   | precio | horario               |
      | Exploradores de ciencia  | Ciencia   | 9   | 12  | Miraflores | 140    | Sábados 10:00 a. m.  |
      | Pintura creativa         | Arte      | 7   | 11  | Ate        | 120    | Domingos 11:00 a. m. |

  Scenario Outline: US12 impide publicar fichas sin datos obligatorios
    Given el proveedor P-01 dispone del formulario de publicación
    When intenta publicar una ficha con nombre <nombre> y horario <horario>
    Then el sistema informa qué campos están vacíos y no publica la ficha
    Examples: campos faltantes
      | nombre    | horario |
      |           | Sábado  |
      | Taller A  |         |
      |           |         |
