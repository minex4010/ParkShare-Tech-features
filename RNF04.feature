# language: es
@EP05 @RNF04 @HU-NF04 @no-funcional
Característica: RNF04 Compatibilidad con Android e iOS
  Epic EP05 · Control de acceso y uso del espacio
  Como usuario de ParkShare, quiero que la aplicación funcione de forma consistente tanto en Android como en iOS, para que conductores y propietarios operen sin barreras según su dispositivo.

  # Criterio de origen: RNF04-AC01
  Escenario: AC01 · Ejecución correcta de flujos principales en Android (positivo)
    Dado que la aplicación está instalada en un dispositivo Android soportado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | sistema_operativo | Android 11 o superior |
      | flujo | Mapa, reserva, pago y lectura de QR |
    Cuando el usuario ejecuta los flujos principales
    Entonces todas las pantallas, permisos de GPS/cámara y notificaciones operan sin errores ni cierres inesperados

  # Criterio de origen: RNF04-AC02
  Escenario: AC02 · Ejecución correcta de flujos principales en iOS (positivo)
    Dado que la aplicación está instalada en un dispositivo iOS soportado
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | sistema_operativo | iOS 15 o superior |
      | flujo | Mapa, reserva, pago y lectura de QR |
    Cuando el usuario ejecuta los flujos principales
    Entonces todas las pantallas, permisos de GPS/cámara y notificaciones operan sin errores ni cierres inesperados
