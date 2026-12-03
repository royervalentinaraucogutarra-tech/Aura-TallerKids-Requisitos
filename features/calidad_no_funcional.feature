# TallerKids / Aura — requisitos de calidad propuestos (pendientes de aprobación)
Feature: Calidad no funcional de TallerKids
  Las metas numéricas son preliminares; no existen mediciones ejecutadas.

  Scenario: AT-RNF01-01 - Tiempo de respuesta del catálogo
    Given existen 1000 fichas y 20 usuarios concurrentes simulados
    When se miden los tiempos de respuesta del catálogo
    Then el percentil 95 calculado debe ser menor o igual a 3 segundos

  Scenario: AT-RNF01-02 - Tiempo de respuesta de filtros
    Given existen 1000 fichas y 20 usuarios concurrentes simulados
    When se miden los tiempos de consulta filtrada
    Then el percentil 95 calculado debe ser menor o igual a 3 segundos

  Scenario: AT-RNF02-01 - Comunicación de acceso segura
    Given el formulario de autenticación está disponible
    When se solicita el acceso usando HTTP
    Then se exige HTTPS y no se transmiten credenciales mediante HTTP

  Scenario: AT-RNF02-02 - Cierre de sesión invalida el acceso
    Given el proveedor se ha autenticado
    When cierra sesión e intenta ingresar al panel protegido
    Then el sistema vuelve a solicitar autenticación

  Scenario: AT-RNF03-01 - Navegación por teclado
    Given el catálogo y sus filtros están visibles
    When el usuario navega con Tab y Enter
    Then puede alcanzar y activar las opciones principales sin mouse

  Scenario: AT-RNF03-02 - Foco visible
    Given el formulario de búsqueda está disponible
    When el usuario recorre sus controles mediante Tab
    Then cada control enfocado presenta una indicación visual perceptible

  Scenario: AT-RNF04-01 - Disponibilidad mensual de servicio
    Given se dispone de registros de monitoreo durante 30 días
    When se calcula disponibilidad como tiempo disponible dividido por tiempo total
    Then la disponibilidad resultante debe ser mayor o igual a 99 por ciento

  Scenario: AT-RNF04-02 - Registro de interrupciones
    Given existe monitoreo del servicio en un entorno de pruebas
    When se simula una interrupción y se restaura el servicio
    Then el monitoreo registra inicio y fin de la interrupción
