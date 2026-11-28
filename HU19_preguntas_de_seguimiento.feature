@EP04 @HU19 @funcional
Feature: HU19 - Preguntas de seguimiento
  Como recién egresado
  Quiero recibir preguntas de seguimiento según mis respuestas
  Para experimentar una entrevista más dinámica y realista

  Background:
    Given el recién egresado se encuentra en una simulación activa

  @AT19.1 @positivo
  Scenario Outline: Pregunta de seguimiento generada a partir de la respuesta
    Given el recién egresado respondió la pregunta "<pregunta>"
    And su respuesta menciona "<tema_mencionado>"
    When InterviewAI analiza el contenido de la respuesta
    Then el sistema genera una pregunta de seguimiento relacionada con "<tema_mencionado>"

    Examples:
      | pregunta                                        | tema_mencionado                     |
      | Cuéntame sobre un proyecto que hayas realizado  | un sistema de inventario en C++     |
      | ¿Cómo trabajas en equipo?                       | un conflicto en un trabajo grupal   |
      | ¿Por qué te interesa este puesto?               | su interés por el análisis de datos |

  @AT19.2 @negativo
  Scenario Outline: Respuesta vacía o insuficiente
    Given el recién egresado envió la respuesta "<respuesta>"
    When el sistema intenta generar una pregunta de seguimiento
    Then InterviewAI solicita completar la respuesta antes de continuar
    And no muestra la siguiente pregunta

    Examples:
      | respuesta |
      |           |
      | Sí.       |
      | No sé.    |
