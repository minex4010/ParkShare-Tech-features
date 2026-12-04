# language: es
@EP06 @HU19 @funcional
Característica: HU19 Abono al propietario por Yape o Plin
  Epic EP06 · Precios y pagos (Equivalente Cap. III: HU17)
  Como dueño de cochera, quiero recibir el pago de cada reserva en mi Yape o Plin, para evitar el manejo de efectivo y el cobro manual.

  # Criterio de origen: HU19-AC01
  Escenario: AC01 · Transferencia automática al completar una reserva (positivo)
    Dado que una reserva se completó y el vehículo registró su salida
    Y el propietario tiene vinculada su cuenta de Yape o Plin
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | monto_total | S/ 20.00 |
      | comision_parkshare | 10 % (S/ 2.00) |
      | monto_neto_propietario | S/ 18.00 |
    Cuando termina el tiempo reservado y se liquida la reserva
    Entonces el monto neto se transfiere automáticamente a la cuenta Yape o Plin del propietario y se envía una notificación de abono

  # Criterio de origen: HU19-AC02
  Escenario: AC02 · Retención temporal por cuenta Yape o Plin no vinculada (alterno)
    Dado que una reserva se completó pero el propietario aún no registró su número de Yape o Plin
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | cuenta_cobro | No configurada |
    Cuando el sistema intenta liquidar el abono
    Entonces el saldo queda como "Pendiente de abono" y la app notifica al propietario para registrar su billetera digital

  # Criterio de origen: HU19-AC03
  Escenario: AC03 · Reintento automático ante fallo temporal en la transferencia (negativo)
    Dado que la pasarela de desembolso devuelve un error temporal de conexión al abonar a Yape o Plin
    Y se usan los siguientes datos de prueba:
      | dato | valor |
      | estado_transferencia | Error de red |
    Cuando ocurre el fallo en el abono
    Entonces el sistema marca el pago como "En reintento", programa un reintento automático e informa al propietario en su historial
