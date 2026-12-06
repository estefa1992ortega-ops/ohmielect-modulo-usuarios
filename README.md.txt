# OhmiElec (Electricol) — Módulo Web Integrado (Usuarios y Cotizaciones)

**Evidencia:** GA7-220501096-AA3-EV02 — Codificación de módulos del software  
**Programa:** Análisis y Desarrollo de Software — SENA  

## 1. Trazabilidad con artefactos del ciclo del software

La codificación de los módulos de **Usuarios** y **Cotizaciones** se construyó a partir de los artefactos previos del ciclo de vida del software:

* **Diagramas de casos de uso e historias de usuario:** Contempla la gestión de usuarios y el registro, consulta y eliminación de cotizaciones de resistencias industriales para Electricol.
* **Diagrama de clases y arquitectura MVC:** Separación por capas en paquetes `model` (`Usuario`, `Cotizacion`), `dao` (`UsuarioDAO`, `CotizacionDAO`) y `controller` (`UsuarioServlet`, `CotizacionServlet`).
* **Diseños y prototipos:** Implementación en vistas JSP con navegación entre módulos, formularios con validación y tablas con cálculo automático de subtotales.
* **Informe técnico y plan de trabajo con tecnologías seleccionadas:** Construido con Java, Maven (`pom.xml`), Servlets, JSP y Apache Tomcat, versionado con Git y GitHub.

## 2. Estándares de codificación y control de versiones

* Clases en *UpperCamelCase*, atributos, métodos y variables en *lowerCamelCase* y paquetes en minúsculas.
* Comentarios explicativos en clases, lógica de negocio y validaciones.
* Control de versiones mediante commits descriptivos en Git y GitHub.