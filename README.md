# ParkShare Tech — Pruebas de Aceptación (Gherkin)

Repositorio de especificaciones ejecutables y pruebas de aceptación en formato **Gherkin (`# language: es`)** para **ParkShare**, plataforma móvil colaborativa con geolocalización en tiempo real para la reserva, gestión y pago digital de espacios de estacionamiento privados subutilizados en Lima Metropolitana.

**Curso:** 1ASI0786 – Ingeniería de Requisitos (UPC, 2026-II)  
**Startup:** ParkShare Tech  

## Estructura del repositorio

```text
parkshare-features/
├── README.md
└── features/
    ├── HU01.feature ... HU22.feature
    └── RNF01.feature ... RNF05.feature
```

## Cobertura de pruebas de aceptación

El repositorio contiene **27 archivos `.feature`** (22 historias funcionales y 5 requisitos no funcionales) que suman **69 escenarios** trazados a las 7 épicas del proyecto:

| Épica | Archivo | Historia / Requisito | Escenarios | Equivalente Cap. III |
| :--- | :--- | :--- | :---: | :--- |
| EP01 | `HU01.feature` | Registro de cuenta por rol | 3 | — |
| EP01 | `HU02.feature` | Inicio de sesión y recuperación de acceso | 3 | — |
| EP01 | `HU03.feature` | Verificación de identidad del conductor | 3 | HU16 |
| EP01 | `RNF05.feature` | Protección de datos personales | 3 | — |
| EP02 | `HU04.feature` | Publicación de cochera con fotos y características | 2 | HU07 |
| EP02 | `HU05.feature` | Disponibilidad en dos toques | 2 | HU15 |
| EP02 | `RNF03.feature` | Usabilidad del Modo Anfitrión Simple | 2 | RNF03 |
| EP03 | `HU06.feature` | Mapa de cocheras cercanas | 3 | HU01 |
| EP03 | `HU07.feature` | Filtrado de cocheras | 3 | HU02 |
| EP03 | `HU08.feature` | Detalle de cochera con fotos, tarifa y reseñas | 2 | HU14 (parcial) |
| EP03 | `HU09.feature` | Navegación hacia la cochera reservada | 2 | HU03 |
| EP03 | `RNF01.feature` | Rendimiento del mapa interactivo | 2 | RNF01 |
| EP04 | `HU10.feature` | Solicitud de reserva por bloque horario | 3 | HU04 |
| EP04 | `HU11.feature` | Respuesta del propietario a las solicitudes | 2 | — |
| EP04 | `HU12.feature` | Cancelación de reserva con reembolso | 2 | HU06 |
| EP04 | `HU13.feature` | Reserva recurrente en días fijos | 2 | — |
| EP05 | `HU14.feature` | Validación de ingreso y salida con QR y geolocalización | 4 | — |
| EP05 | `HU15.feature` | Alerta de fin de reserva y extensión | 2 | — |
| EP05 | `RNF04.feature` | Compatibilidad con Android e iOS | 2 | — |
| EP06 | `HU16.feature` | Definición del precio base por hora | 3 | HU09 |
| EP06 | `HU17.feature` | Ajuste dinámico y desglose del precio | 3 | HU10 |
| EP06 | `HU18.feature` | Pago de la reserva en la app | 3 | HU05 |
| EP06 | `HU19.feature` | Abono al propietario por Yape o Plin | 3 | HU17 |
| EP06 | `RNF02.feature` | Seguridad de pagos y cifrado de datos | 3 | RNF02 |
| EP07 | `HU20.feature` | Reporte de cochera ocupada | 3 | HU12 |
| EP07 | `HU21.feature` | Calificación mutua tras la reserva | 2 | HU13 |
| EP07 | `HU22.feature` | Reporte de daños o incidentes | 2 | — |
| **Total** | **27 archivos** | **22 funcionales + 5 no funcionales** | **69** | |

## Integrantes

- Rios Salazar, Gabriel Sebastián (u20251e0738)
- Quichca Orado, Kevin Jeanpiere (u20251d915)
- Pérez Valenzuela, Álvaro Gabriel (u20251d548)
- Ramirez Vera, Marcelo Amir (U202510759)
- Tello Muñoz, Anyerly Víctor James (U20251A146)
- Bravo Segura, Miguel Esteban (u202521562)
