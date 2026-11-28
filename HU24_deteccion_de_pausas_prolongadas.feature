@EP05 @HU24 @funcional
Feature: HU24 - Detección de pausas prolongadas
  Como recién egresado
  Quiero conocer las pausas prolongadas detectadas durante la entrevista
  Para mejorar mi fluidez al responder

  Background:
    Given el umbral de pausa prolongada es de 4 segundos

  @AT24.1 @positivo
  Scenario: Pausas prolongadas identificadas
    Given el recién egresado completó una respuesta con los siguientes silencios:
      | momento | duracion_segundos |
      | 0:12    | 2                 |
      | 0:35    | 5                 |
      | 1:02    | 6                 |
      | 1:40    | 9                 |
    When el sistema analiza el ritmo y desarrollo de la respuesta
    Then InterviewAI identifica 3 pausas prolongadas
    And las presenta dentro de la retroalimentación con su momento y duración

  @AT24.2 @negativo
  Scenario: Respuesta sin pausas prolongadas
    Given el recién egresado completó una respuesta sin silencios mayores a 4 segundos
    When el sistema analiza su desempeño
    Then InterviewAI informa que no se detectaron pausas significativas
