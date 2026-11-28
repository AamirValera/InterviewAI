@EP09 @HU41 @no_funcional @seguridad
Feature: HU41 - Protección de información del usuario
  Como recién egresado
  Quiero que mis datos personales, respuestas y resultados de las simulaciones estén protegidos
  Para utilizar InterviewAI con confianza

  @AT41.1 @positivo
  Scenario: Acceso solo a la información del propio perfil
    Given los siguientes usuarios tienen información almacenada en InterviewAI:
      | usuario  | simulaciones | resultados |
      | aamirv   | 4            | 4          |
      | usuariox | 2            | 2          |
    When "aamirv" inicia sesión con credenciales válidas
    Then el sistema muestra únicamente las 4 simulaciones y resultados de "aamirv"
    And no muestra información de "usuariox"

  @AT41.2 @negativo
  Scenario Outline: Intento de acceso sin una sesión válida
    Given una persona no tiene una sesión válida para la cuenta de "aamirv"
    When intenta acceder directamente a "<recurso>"
    Then InterviewAI rechaza el acceso
    And no muestra la información protegida

    Examples:
      | recurso                           |
      | /perfil/aamirv                    |
      | /simulaciones/aamirv/historial    |
      | /resultados/aamirv/simulacion/12  |
