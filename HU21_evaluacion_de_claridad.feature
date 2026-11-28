@EP05 @HU21 @funcional
Feature: HU21 - Evaluación de claridad
  Como recién egresado
  Quiero recibir una evaluación sobre la claridad de mis respuestas
  Para saber si comunico correctamente mis ideas

  @AT21.1 @positivo
  Scenario: Evaluación de claridad de una respuesta completa
    Given el recién egresado registró una respuesta completa a la pregunta 3
    When el sistema analiza el contenido de la respuesta
    Then InterviewAI muestra la evaluación de claridad con los siguientes elementos:
      | elemento               | ejemplo                                     |
      | Porcentaje de claridad | 82 %                                        |
      | Nivel                  | Buena                                       |
      | Observación            | Expresa la idea principal de forma directa  |

  @AT21.2 @negativo
  Scenario Outline: Respuesta sin contenido suficiente para evaluar
    Given el recién egresado registró la respuesta "<respuesta>"
    When el sistema intenta evaluar su claridad
    Then InterviewAI informa que no existe información suficiente para realizar una evaluación adecuada

    Examples:
      | respuesta |
      | Sí.       |
      | Ok.       |
      | No sé.    |
