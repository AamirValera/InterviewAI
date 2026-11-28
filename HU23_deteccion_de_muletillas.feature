@EP05 @HU23 @funcional
Feature: HU23 - Detección de muletillas
  Como recién egresado
  Quiero identificar las muletillas utilizadas durante mis respuestas
  Para mejorar mi forma de comunicarme

  @AT23.1 @positivo
  Scenario: Muletillas detectadas en las respuestas
    Given el recién egresado completó las respuestas de la simulación
    And sus respuestas contienen las siguientes muletillas:
      | muletilla | veces |
      | este      | 3     |
      | o sea     | 2     |
      | eh        | 1     |
    When el sistema analiza el contenido registrado
    Then InterviewAI muestra en la retroalimentación un total de 6 muletillas
    And detalla cada muletilla con la cantidad de veces que fue utilizada

  @AT23.2 @negativo
  Scenario: Respuesta sin muletillas
    Given el recién egresado completó una respuesta sin muletillas identificables
    When el sistema analiza dicha respuesta
    Then InterviewAI informa que no se detectaron muletillas relevantes
