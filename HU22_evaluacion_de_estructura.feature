@EP05 @HU22 @funcional
Feature: HU22 - Evaluación de estructura
  Como recién egresado
  Quiero conocer si mis respuestas tienen una estructura adecuada
  Para aprender a organizar mejor mis ideas durante una entrevista

  @AT22.1 @positivo
    Scenario: Observaciones sobre la estructura de una respuesta completa
    Given el recién egresado registró una respuesta completa que <situacion>
    When el sistema procesa el contenido de la respuesta
    Then InterviewAI muestra la observación "<observacion>"

    Examples:
      | situacion                             | observacion                                          |
      | tiene inicio, desarrollo y conclusión | La respuesta presenta una estructura clara           |
      | no incluye el resultado obtenido      | Agrega el resultado de tu experiencia                |
      | presenta las ideas en desorden        | Ordena tus ideas: situación, acción y resultado      |

  @AT22.2 @negativo
    Scenario: Respuesta incompleta
    Given el recién egresado registró una respuesta incompleta
    When el sistema intenta analizar su estructura
    Then InterviewAI informa que no puede evaluar adecuadamente la organización de la respuesta
