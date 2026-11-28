@EP09 @HU43 @no_funcional @rendimiento
Feature: HU43 - Rendimiento de la plataforma
  Como recién egresado
  Quiero que las funciones principales de InterviewAI respondan rápidamente
  Para realizar mis prácticas sin interrupciones ni tiempos de espera excesivos

  @AT43.1 @positivo
  Scenario Outline: Funcionalidades principales responden en 3 segundos o menos
    Given InterviewAI funciona bajo condiciones normales
    And la operación "<operacion>" no depende del procesamiento de inteligencia artificial
    When el recién egresado realiza la operación "<operacion>"
    Then el sistema muestra la información solicitada en un máximo de 3 segundos

    Examples:
      | operacion               |
      | Cargar una pregunta     |
      | Registrar una respuesta |
      | Consultar un resultado  |

  @AT43.2 @negativo
  Scenario: Tiempo de respuesta excedido
    Given el recién egresado solicita consultar un resultado
    When el tiempo de respuesta supera los 3 segundos por un problema del sistema
    Then la plataforma informa que la operación continúa en proceso
    And la interfaz no queda sin respuesta
