# TallerKids / Aura — Casos de aceptación documentales
 # Los escenarios están pendientes de implementación y ejecución.
Feature: Evaluación transparente de alternativas
  Como equipo Aura
  Queremos especificar resultados observables de la plataforma
  Para comprobar el alcance de las historias de usuario del Product Backlog

  # US04: Consultar ficha estandarizada
  Scenario: AT-US04-01 - Ficha con atributos estandarizados
    Given que TK-ARTE-01 está publicado y dispone de datos válidos
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US04-01 | DT-01 |
    When FAM-01 abre la ficha TK-ARTE-01
    Then la ficha muestra nombre, categoría, edades, precio, horarios, ubicación y contacto registrados

  Scenario: AT-US04-02 - Dato no obligatorio ausente
    Given que TK-ART-04 carece de un dato declarado no obligatorio
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US04-02 | DT-04; dato opcional faltante |
    When FAM-01 abre la ficha de TK-ART-04
    Then la ficha identifica ese campo con «Información no disponible» y no inventa valores

  # US06: Comparar alternativas
  Scenario: AT-US06-01 - Comparación de dos o tres talleres
    Given que hay al menos tres fichas publicadas seleccionables
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US06-01 | DT-01, DT-02, DT-03 |
    When FAM-01 selecciona TK-ARTE-01, TK-TEC-02 y TK-DEP-03 y pulsa Comparar
    Then se presenta tabla con categoría, edad, precio, horario y ubicación alineados por taller

  Scenario: AT-US06-02 - Rechazo de cuarto taller
    Given que ya existen tres talleres seleccionados para comparar
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US06-02 | DT-01 a DT-04 |
    When FAM-01 intenta seleccionar TK-ART-04 como cuarto
    Then se informa el límite de tres y permanecen seleccionadas únicamente las tres fichas originales

  # US07: Visualizar talleres en un mapa
  Scenario: AT-US07-01 - Mapa de resultados con coordenadas
    Given que el filtro de resultados incluye TK-ARTE-01 y TK-TEC-02 con coordenadas verificables
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US07-01 | DT-01, DT-02 |
    When FAM-01 abre el mapa
    Then se coloca un marcador por cada ficha con geolocalización incluida en el resultado

  Scenario: AT-US07-02 - Sin marcador por localización incompleta
    Given que TK-DEP-03 no dispone de ubicación suficientemente precisa
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US07-02 | DT-03 |
    When FAM-01 abre el mapa con TK-DEP-03 en resultados
    Then no se muestra un marcador inventado para esa ficha, pero se conserva acceso a su detalle

  # US08: Consultar canales de contacto
  Scenario: AT-US08-01 - Canal de contacto informado
    Given que TK-ARTE-01 incluye número telefónico autorizado
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US08-01 | DT-01 |
    When FAM-01 abre la sección Contacto de esa ficha
    Then se muestran los canales que configuró el proveedor, sin inventar otros

  Scenario: AT-US08-02 - Sin canal de contacto
    Given que TK-ART-04 no tiene teléfono ni enlace de contacto registrado
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US08-02 | DT-04 |
    When FAM-01 consulta su sección Contacto
    Then se avisa que no hay canales registrados y no se ofrece pago ni matrícula dentro de TallerKids

  # US09: Consultar reseñas publicadas
  Scenario: AT-US09-01 - Reseñas aprobadas visibles
    Given que TK-ARTE-01 tiene RV-01 aprobada, RV-02 pendiente y RV-03 rechazada
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US09-01 | DT-08 |
    When FAM-01 abre la sección Opiniones
    Then se muestra RV-01 y no se muestra RV-02 ni RV-03

  Scenario: AT-US09-02 - Sin reseñas aprobadas
    Given que un taller no tiene opiniones con estado aprobado
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US09-02 | Ficha sin reseñas aprobadas |
    When FAM-01 abre la sección Opiniones
    Then aparece un aviso explícito de ausencia de opiniones publicadas

