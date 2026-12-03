# TallerKids / Aura — Casos de aceptación documentales
 # Los escenarios están pendientes de implementación y ejecución.
Feature: Opiniones y calidad de la información
  Como equipo Aura
  Queremos especificar resultados observables de la plataforma
  Para comprobar el alcance de las historias de usuario del Product Backlog

  # US17: Publicar una reseña
  Scenario: AT-US17-01 - Reseña válida a moderación
    Given que FAM-01 dispone de un alias de prueba y una opinión permitida
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US17-01 | Alias FamiliaPrueba; reseña «La información del horario fue clara» |
    When envía la reseña para TK-ARTE-01
    Then la reseña queda registrada como Pendiente y no es visible públicamente hasta su aprobación

  Scenario: AT-US17-02 - Reseña vacía o con datos de menores
    Given que FAM-01 abre el formulario de reseñas
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US17-02 | Comentario vacío; comentario ficticio con dato personal de menor marcado para prueba |
    When envía un texto vacío o texto con información personal de un menor
    Then se solicita corregir la reseña y no se publica contenido no permitido

  # US18: Reportar información incorrecta
  Scenario: AT-US18-01 - Reporte completo registrado
    Given que FAM-01 está consultando la ficha TK-ARTE-01
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US18-01 | DT-01; motivo Horario incorrecto; descripción ficticia |
    When envía reporte con motivo «Horario incorrecto» y descripción concreta
    Then el sistema guarda el aviso para revisión y confirma recepción sin cambiar automáticamente la ficha

  Scenario: AT-US18-02 - Reporte sin motivo obligatorio
    Given que FAM-01 está en el formulario de reporte de una ficha
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US18-02 | DT-01; motivo vacío; descripción «Información desactualizada» |
    When intenta enviar una descripción sin motivo seleccionado
    Then el sistema exige elegir un motivo y no registra un reporte incompleto

  # US19: Revisar reseñas y reportes
  Scenario: AT-US19-01 - Administrador aprueba una reseña
    Given que ADM-01 tiene permisos y existe RV-02 con estado Pendiente
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US19-01 | ADM-01; RV-02 pendiente; TK-ARTE-01 |
    When revisa RV-02, confirma que cumple reglas y selecciona Aprobar
    Then se registra la decisión y RV-02 pasa a ser pública en el taller correspondiente

  Scenario: AT-US19-02 - Rechazar contenido y conservar trazabilidad
    Given que ADM-01 dispone de una reseña pendiente o un reporte infundado
    And se dispone del siguiente conjunto de datos de aceptación:
      | codigo     | datos |
      | AT-US19-02 | ADM-01; RV-03 o reporte de prueba |
    When rechaza la reseña o cierra el reporte como infundado e introduce la decisión
    Then queda constancia de la resolución y la reseña rechazada no se publica

