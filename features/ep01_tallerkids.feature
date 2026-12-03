# TallerKids / Aura — Casos de aceptación documentales
 # Los escenarios están pendientes de implementación y ejecución.
Feature: Descubrimiento y acceso a talleres
  Como equipo Aura
  Queremos especificar resultados observables de la plataforma
  Para comprobar el alcance de las historias de usuario del Product Backlog

  # US01: Consultar catálogo de talleres
  Scenario: AT-US01-01 - Catálogo con talleres publicados
    Given que existen TK-ARTE-01 y TK-TEC-02 en estado publicado
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US01-01 | DT-01, DT-02, DT-05 |
    When FAM-01 abre la sección Catálogo
    Then se visualizan tarjetas para ambos talleres con nombre, categoría y distrito, sin exponer TK-BOR-05

  Scenario: AT-US01-02 - Catálogo sin publicaciones
    Given que la consulta pública devuelve cero talleres publicados en el ambiente de prueba
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US01-02 | Conjunto público vacío |
    When FAM-01 abre Catálogo
    Then se muestra un mensaje informativo de catálogo vacío sin crear tarjetas inexistentes

  # US02: Filtrar por categoría y edad
  Scenario: AT-US02-01 - Filtro por categoría y edad válida
    Given que TK-ARTE-01, TK-ART-04 y TK-TEC-02 están publicados
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US02-01 | DT-01, DT-02, DT-04; categoría Arte; edad 8 |
    When FAM-01 selecciona categoría Arte y edad 8
    Then solo aparece TK-ARTE-01, que satisface conjuntamente categoría y edad

  Scenario: AT-US02-02 - Edad fuera del rango permitido
    Given que el filtro de edad admite valores de 6 a 16 años
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US02-02 | Edad 5 (fuera de 6–16) |
    When FAM-01 indica edad 5 y pulsa Aplicar
    Then el sistema solicita introducir una edad válida y no aplica el filtro incorrecto

  # US03: Filtrar por precio, horario y distrito
  Scenario: AT-US03-01 - Precio, horario y distrito combinados
    Given que hay fichas publicadas con precios, horario y distrito conocidos
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US03-01 | DT-01, DT-02, DT-04; precio 100–160; sábado; Miraflores |
    When FAM-01 filtra entre S/ 100 y S/ 160, sábado y Miraflores
    Then solo se incluyen talleres que cumplen simultáneamente los tres filtros

  Scenario: AT-US03-02 - Rango de precio inverso
    Given que está visible el formulario de filtros
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US03-02 | Mínimo 200; máximo 100 |
    When FAM-01 introduce precio mínimo S/ 200 y máximo S/ 100 y aplica
    Then se pide corregir el rango y no se presentan resultados basados en un intervalo inválido

  # US05: Gestionar una búsqueda sin resultados
  Scenario: AT-US05-01 - Mensaje sin coincidencias
    Given que los talleres publicados no cumplen los filtros combinados
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US05-01 | DT-01 a DT-04; filtro sin coincidencias |
    When FAM-01 filtra Deportes, edad 6 y distrito San Borja
    Then aparece el aviso «No se encontraron coincidencias» o equivalente explícito

  Scenario: AT-US05-02 - Limpiar filtros restaura catálogo
    Given que FAM-01 observa el aviso de cero resultados y el comando «Limpiar filtros»
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US05-02 | DT-01 a DT-04 |
    When selecciona «Limpiar filtros»
    Then se eliminan los filtros y se muestran nuevamente las fichas publicadas del catálogo general

  # US20: Consultar la plataforma desde móvil
  Scenario: AT-US20-01 - Catálogo usable en móvil
    Given que FAM-01 accede desde una ventana de tamaño móvil de referencia
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US20-01 | Viewport de referencia 390 × 844 px; DT-01 |
    When abre catálogo, filtros y ficha de taller
    Then el contenido esencial es legible e interactivo sin desplazamiento horizontal

  Scenario: AT-US20-02 - Conservar filtros tras cambiar orientación
    Given que FAM-01 mantiene filtros activos en el catálogo del teléfono
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US20-02 | 390 × 844 px a 844 × 390 px; categoría Arte; edad 8 |
    When cambia de vertical a horizontal y vuelve al catálogo
    Then se mantienen los filtros y el contenido sigue siendo legible en la nueva orientación


  # Escenarios tabulados adicionales del epic core (US03).
  Scenario Outline: US03 filtra conjuntos válidos de búsqueda
    Given existen talleres publicados con precio, día y distrito registrados
    When el padre aplica un filtro con los siguientes valores:
      | precio_min | precio_max | dia      | distrito     |
      | <minimo>   | <maximo>   | <dia>    | <distrito>   |
    Then solo aparecen talleres que cumplen conjuntamente todos esos valores
    Examples: conjuntos de entrada válidos
      | minimo | maximo | dia      | distrito     |
      | 100    | 160    | Sábado   | Miraflores   |
      | 80     | 180    | Domingo  | Ate          |

  Scenario Outline: US03 rechaza rangos de precio inconsistentes
    Given el formulario de filtros está disponible
    When el padre ingresa el precio mínimo <minimo> y el máximo <maximo>
    Then el sistema solicita corregir los valores y no aplica el rango inválido
    Examples: intervalos inválidos
      | minimo | maximo |
      | 200    | 100    |
      | 160    | 90     |
