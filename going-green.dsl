workspace "Going Green" "Modelo C4 con los niveles de contexto y contenedores del sistema Going Green." {

    !impliedRelationships false

    model {
        cliente = person "Cliente" "Persona que desea vender, reutilizar o reciclar un dispositivo electrónico."
        operador = person "Operador del quiosco" "Empleado que ayuda al cliente a registrar el dispositivo y obtener una cotización desde un quiosco físico."
        inspector = person "Inspector técnico" "Especialista que revisa el estado físico y funcional del dispositivo recibido."
        administrador = person "Administrador del sistema" "Gestiona el catálogo de dispositivos, las reglas de cotización, los parámetros y los usuarios."
        soporte = person "Personal de soporte" "Atiende incidentes, reclamos y consultas relacionadas con cotizaciones, pagos y envíos."

        identidad = softwareSystem "Proveedor de autenticación" "Autentica usuarios, valida credenciales y administra roles y permisos." {
            tags "Externo"
        }

        pagosExternos = softwareSystem "Pasarela de pagos" "Procesa los pagos correspondientes a los dispositivos aceptados." {
            tags "Externo"
        }

        logisticaExterna = softwareSystem "Proveedor logístico" "Gestiona la recolección, transporte, entrega y seguimiento de los dispositivos." {
            tags "Externo"
        }

        notificacionesExternas = softwareSystem "Servicio de notificaciones" "Envía correos electrónicos, mensajes SMS y notificaciones transaccionales." {
            tags "Externo"
        }

        dispositivosExternos = softwareSystem "Base externa de dispositivos" "Proporciona información técnica sobre marcas, modelos y especificaciones de dispositivos." {
            tags "Externo"
        }

        analitica = softwareSystem "Plataforma de analítica" "Analiza cotizaciones, dispositivos recibidos, pagos y comportamiento de los usuarios." {
            tags "Externo"
        }

        monitoreo = softwareSystem "Plataforma de monitoreo" "Recopila métricas, registros, trazas y alertas operacionales del sistema." {
            tags "Externo"
        }

        goingGreen = softwareSystem "Sistema Going Green" "Plataforma que administra clientes, dispositivos, cotizaciones, inspecciones, órdenes, pagos, envíos, reglas de negocio y notificaciones." {
            interfazCliente = container "Interfaz cliente / quiosco" "Permite registrar dispositivos, solicitar cotizaciones y consultar su estado." "React"
            portalAdministrativo = container "Portal administrativo y soporte" "Gestiona catálogo, reglas, inspecciones, usuarios e incidentes." "React / Angular"
            apiGateway = container "API Gateway" "Enruta solicitudes, valida tokens y aplica políticas de seguridad." "Spring Cloud Gateway"

            servicioAutenticacion = container "Microservicio de autenticación" "Autentica usuarios, valida tokens y aplica autorización por roles." "Spring Boot"
            servicioCotizaciones = container "Microservicio de cotizaciones" "Genera cotizaciones según el dispositivo, su estado y las reglas vigentes." "Spring Boot"
            servicioInspecciones = container "Microservicio de inspecciones" "Registra evaluaciones técnicas y la valoración definitiva." "Spring Boot"
            servicioOrdenes = container "Microservicio de órdenes" "Gestiona la aceptación y el ciclo de vida de las órdenes." "Spring Boot"
            servicioCatalogo = container "Microservicio de catálogo" "Gestiona tipos, categorías, marcas y modelos aceptados." "Spring Boot"
            servicioLogistica = container "Microservicio de logística" "Gestiona recolecciones, guías, transporte y seguimiento." "Spring Boot"
            servicioPagos = container "Microservicio de pagos" "Gestiona solicitudes, estados y conciliación de pagos." "Spring Boot"
            servicioNotificaciones = container "Microservicio de notificaciones" "Genera y gestiona notificaciones transaccionales." "Spring Boot"
            recolectorTelemetria = container "Recolector de telemetría" "Recopila métricas, logs y trazas operacionales." "OpenTelemetry"

            dbAutenticacion = container "Base de datos de autenticación" "Almacena usuarios, sesiones y datos de seguridad." "PostgreSQL" {
                tags "Base de datos"
            }

            dbCotizaciones = container "Base de datos de cotizaciones" "Almacena cotizaciones y reglas aplicadas." "PostgreSQL" {
                tags "Base de datos"
            }

            dbInspecciones = container "Base de datos de inspecciones" "Almacena resultados y evidencias técnicas." "PostgreSQL" {
                tags "Base de datos"
            }

            dbOrdenes = container "Base de datos de órdenes" "Almacena órdenes y su historial de estados." "PostgreSQL" {
                tags "Base de datos"
            }

            dbCatalogo = container "Base de datos de catálogo" "Almacena tipos, categorías, marcas y modelos." "PostgreSQL" {
                tags "Base de datos"
            }

            dbLogistica = container "Base de datos de logística" "Almacena guías, recolecciones y seguimientos." "PostgreSQL" {
                tags "Base de datos"
            }

            dbPagos = container "Base de datos de pagos" "Almacena transacciones y estados de pago." "PostgreSQL" {
                tags "Base de datos"
            }

            dbNotificaciones = container "Base de datos de notificaciones" "Almacena plantillas, envíos y estados." "PostgreSQL" {
                tags "Base de datos"
            }
        }

        cliente -> goingGreen "Registra dispositivos, solicita cotizaciones, acepta ofertas y consulta el estado del proceso." "HTTPS"
        operador -> goingGreen "Registra clientes y dispositivos, genera cotizaciones y entrega instrucciones." "HTTPS"
        inspector -> goingGreen "Consulta equipos recibidos y registra los resultados de la inspección técnica." "HTTPS"
        administrador -> goingGreen "Administra dispositivos, reglas de cotización, parámetros, usuarios y reportes." "HTTPS"
        soporte -> goingGreen "Consulta operaciones, revisa incidentes y gestiona reclamos de los clientes." "HTTPS"

        goingGreen -> identidad "Solicita autenticación, validación de tokens y autorización por roles." "OAuth 2.0 / OIDC"
        goingGreen -> pagosExternos "Solicita pagos y consulta el estado de las transacciones." "API REST / HTTPS"
        pagosExternos -> goingGreen "Notifica pagos aprobados, rechazados o pendientes." "Webhook / HTTPS"
        goingGreen -> logisticaExterna "Solicita recolecciones, genera guías y consulta el seguimiento." "API REST / HTTPS"
        logisticaExterna -> goingGreen "Actualiza los estados de recolección, transporte y entrega." "Webhook / HTTP"
        goingGreen -> notificacionesExternas "Solicita el envío de confirmaciones, alertas y actualizaciones." "API REST / Eventos"
        goingGreen -> dispositivosExternos "Consulta marcas, modelos y especificaciones técnicas." "API REST / HTTPS"
        goingGreen -> analitica "Envía eventos anonimizados para el análisis del negocio." "Eventos JSON / HTTPS"
        goingGreen -> monitoreo "Envía métricas, logs, trazas y eventos operacionales." "OpenTelemetry / HTTPS"

        cliente -> interfazCliente "Registra dispositivos, solicita cotizaciones, acepta ofertas y consulta el estado del proceso." "HTTPS"
        operador -> interfazCliente "Registra clientes y dispositivos, genera cotizaciones y entrega instrucciones." "HTTPS"
        inspector -> portalAdministrativo "Consulta equipos recibidos y registra los resultados de la inspección técnica." "HTTPS"
        administrador -> portalAdministrativo "Administra dispositivos, reglas de cotización, parámetros, usuarios y reportes." "HTTPS"
        soporte -> portalAdministrativo "Consulta operaciones, revisa incidentes y gestiona reclamos de los clientes." "HTTPS"

        interfazCliente -> apiGateway "Consume la API." "JSON / HTTPS"
        portalAdministrativo -> apiGateway "Consume la API de administración y soporte." "JSON / HTTPS"

        apiGateway -> servicioAutenticacion "Solicita autenticación y autorización." "REST / HTTPS"
        apiGateway -> servicioCatalogo "Consulta el catálogo." "REST / HTTPS"
        apiGateway -> servicioCotizaciones "Solicita una cotización." "REST / HTTPS"
        apiGateway -> servicioOrdenes "Gestiona la orden." "REST / HTTPS"
        apiGateway -> servicioInspecciones "Gestiona inspecciones." "REST / HTTPS"
        apiGateway -> servicioNotificaciones "Publica una solicitud de notificación." "REST / HTTPS"
        apiGateway -> servicioPagos "Solicita el procesamiento del pago." "REST / HTTPS"
        apiGateway -> servicioLogistica "Solicita gestión de logística." "REST / HTTPS"

        servicioAutenticacion -> dbAutenticacion "Lee y escribe usuarios, sesiones y datos de seguridad." "SQL"
        servicioCotizaciones -> dbCotizaciones "Lee y escribe cotizaciones." "SQL"
        servicioInspecciones -> dbInspecciones "Lee y escribe resultados y evidencias de inspección." "SQL"
        servicioOrdenes -> dbOrdenes "Lee y escribe órdenes." "SQL"
        servicioCatalogo -> dbCatalogo "Lee y escribe el catálogo." "SQL"
        servicioLogistica -> dbLogistica "Lee y escribe guías, recolecciones y seguimientos." "SQL"
        servicioPagos -> dbPagos "Lee y escribe transacciones y estados de pago." "SQL"
        servicioNotificaciones -> dbNotificaciones "Lee y escribe plantillas, envíos y estados de notificación." "SQL"

        servicioAutenticacion -> identidad "Solicita autenticación, validación de tokens y autorización por roles." "OAuth 2.0 / OIDC"
        servicioPagos -> pagosExternos "Solicita pagos y consulta el estado de las transacciones." "API REST / HTTPS"
        pagosExternos -> servicioPagos "Notifica pagos aprobados, rechazados o pendientes." "Webhook / HTTPS"
        servicioLogistica -> logisticaExterna "Solicita recolecciones, genera guías y consulta el seguimiento." "API REST / HTTPS"
        logisticaExterna -> servicioLogistica "Actualiza los estados de recolección, transporte y entrega." "Webhook / HTTP"
        servicioNotificaciones -> notificacionesExternas "Solicita el envío de confirmaciones, alertas y actualizaciones." "API REST / Eventos"
        servicioCatalogo -> dispositivosExternos "Consulta marcas, modelos y especificaciones técnicas." "API REST / HTTPS"
        recolectorTelemetria -> analitica "Envía eventos anonimizados para el análisis del negocio." "Eventos JSON / HTTPS"
        recolectorTelemetria -> monitoreo "Envía métricas, logs, trazas y eventos operacionales." "OpenTelemetry / HTTPS"
    }

    views {
        systemContext goingGreen "Contexto" "Diagrama de contexto del sistema Going Green." {
            include *
            autoLayout lr
        }

        container goingGreen "Contenedores" "Diagrama de contenedores del sistema Going Green." {
            include *
            autoLayout lr
        }

        styles {
            element "Person" {
                shape Person
                background #083F75
                color #FFFFFF
            }

            element "Software System" {
                shape RoundedBox
                background #1061B0
                color #FFFFFF
            }

            element "Externo" {
                background #8C8496
                color #FFFFFF
            }

            element "Container" {
                shape RoundedBox
                background #23A2D9
                color #FFFFFF
            }

            element "Base de datos" {
                shape Cylinder
                background #23A2D9
                color #FFFFFF
            }

            relationship "Relationship" {
                color #828282
                thickness 2
            }
        }
    }
}
