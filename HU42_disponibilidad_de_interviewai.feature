@EP09 @HU42 @no_funcional @disponibilidad
Feature: HU42 - Disponibilidad de InterviewAI
  Como recién egresado
  Quiero que InterviewAI esté disponible cuando necesite practicar una entrevista
  Para poder prepararme en el momento que tenga libre

  @AT42.1 @positivo
  Scenario Outline: Funcionalidades principales disponibles
    Given el servicio de InterviewAI funciona con normalidad
    When el recién egresado accede a "<funcionalidad>"
    Then la funcionalidad "<funcionalidad>" se carga correctamente

    Examples:
      | funcionalidad             |
      | Configurar entrevista     |
      | Iniciar simulación        |
      | Ver resultados            |
      | Historial de simulaciones |

  @AT42.2 @negativo
  Scenario: Interrupción temporal del servicio
    Given el servicio de generación de preguntas presenta una interrupción temporal
    When el recién egresado intenta iniciar una simulación
    Then el sistema muestra el mensaje "El servicio no está disponible en este momento. Inténtalo más tarde."
    And no muestra preguntas incompletas ni información incorrecta
