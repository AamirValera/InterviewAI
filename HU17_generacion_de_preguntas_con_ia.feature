@EP04 @HU17 @funcional
Feature: HU17 - Generación de preguntas con IA
  Como recién egresado
  Quiero recibir preguntas generadas por inteligencia artificial
  Para practicar diferentes situaciones de entrevista

  @AT17.1 @positivo
  Scenario Outline: Preguntas generadas según el perfil y la configuración
    Given el recién egresado inició una simulación válida de tipo "<tipo_entrevista>"
    And eligió <cantidad> preguntas
    When el sistema procesa su perfil y su configuración
    Then InterviewAI genera <cantidad> preguntas mediante inteligencia artificial
    And las presenta una por una durante la entrevista

    Examples:
      | tipo_entrevista  | cantidad |
      | Técnica          | 10       |
      | Conductual       | 5        |
      | Por competencias | 15       |

  @AT17.2 @negativo
  Scenario: Error en la generación de preguntas
    Given el recién egresado inició una simulación válida
    When el servicio de inteligencia artificial no logra generar las preguntas
    Then InterviewAI informa que ocurrió un error al generar las preguntas
    And muestra la opción "Intentar nuevamente"
