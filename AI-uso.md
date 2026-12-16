<div align="right">

<sub>[Inicio](README.md) · [Estructura](ESTRUCTURA.md) · [RUP](RUP/README.md) · [Documentación](docs/README.md) [ [Propuesta inicial](docs/propuesta/README.md) · **Uso de IA** ]</sub>

</div>

# Uso de IA

Declaración de uso de inteligencia artificial en el proyecto **pyTPIA**, tanto en el ámbito funcional del sistema diseñado como en el apoyo documental del repositorio.

## IA en el producto (`pyTPIA`)

El propio núcleo de la aplicación propuesta en [`docs/propuesta/email.txt`](docs/propuesta/email.txt) utiliza inteligencia artificial para dos funciones principales:

- **Selección multicriterio de planes propuestos**: analizar disponibilidad (días y horarios), distancia, precio respecto al presupuesto máximo y preferencias individuales, manteniendo el mismo peso para todos los miembros del grupo y generando una explicación legible del motivo de la recomendación.
- **Recomendación aprendida de nuevos planes**: aprender de las valoraciones emitidas tras cada quedada realizada para sugerir nuevas actividades y planes sin necesidad de que los miembros los propongan manualmente.

## IA en la elaboración del repositorio

- **Estructuración y modelado asistido**: conversión del borrador de propuesta y de la pizarra inicial ([`bocetoInicial.jpeg`](images/pizarras/bocetoInicial.jpeg)) a la estructura documental basada en `26-27-IdSw1-SDR` y `pyCelda`, formalización de diagramas PlantUML (`.puml`) y exportación a `.svg`.
- **Supervisión humana**: los requisitos, decisiones de modelado (`D-xx`) y dudas abiertas reflejadas en [`docs/propuesta/README.md`](docs/propuesta/README.md) distinguen explícitamente qué procede de la propuesta original del equipo y qué ha sido formalizado o inferido durante el modelado RUP para su validación.

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
