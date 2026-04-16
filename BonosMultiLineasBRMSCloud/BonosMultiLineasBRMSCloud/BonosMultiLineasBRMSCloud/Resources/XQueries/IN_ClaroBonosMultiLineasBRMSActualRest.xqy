xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns1="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";
(:: import schema at "../../../../CON_BonosMultiLineasBRMSDecision/CON_BonosMultiLineasBRMSDecision/Resources/XSD/ClaroBonosMultiLineasRuleSet.xsd" ::)

declare variable $inXml as element() (:: schema-element(ns1:Request) ::) external;

declare function local:func($inXml as element() (:: schema-element(ns1:Request) ::)) as element() (:: schema-element(ns1:Request) ::) {
    <ns1:Request>
        {
            if ($inXml/ns1:DecisionID)
            then <ns1:DecisionID>{fn:data($inXml/ns1:DecisionID)}</ns1:DecisionID>
            else ()
        }
        <ns1:Solicitud>
            {
                if ($inXml/ns1:Solicitud/cliente)
                then 
                    <cliente>
                        <antiguedadCliente>{fn:data($inXml/ns1:Solicitud/cliente/antiguedadCliente)}</antiguedadCliente>
                        {
                            if ($inXml/ns1:Solicitud/cliente/billingAccount)
                            then <billingAccount>{fn:data($inXml/ns1:Solicitud/cliente/billingAccount)}</billingAccount>
                            else ()
                        }
                        <candidatoFullClaro>{fn:data($inXml/ns1:Solicitud/cliente/candidatoFullClaro)}</candidatoFullClaro>
                        <cantLineaNewDia>{fn:data($inXml/ns1:Solicitud/cliente/cantLineaNewDia)}</cantLineaNewDia>
                        <cargoFijoInicial>{fn:data($inXml/ns1:Solicitud/cliente/cargoFijoInicial)}</cargoFijoInicial>
                        {
                            if ($inXml/ns1:Solicitud/cliente/cicloFact)
                            then <cicloFact>{fn:data($inXml/ns1:Solicitud/cliente/cicloFact)}</cicloFact>
                            else ()
                        }
                        <clienteFullClaro>{fn:data($inXml/ns1:Solicitud/cliente/clienteFullClaro)}</clienteFullClaro>
                        {
                            if ($inXml/ns1:Solicitud/cliente/codDeptCliente)
                            then <codDeptCliente>{fn:data($inXml/ns1:Solicitud/cliente/codDeptCliente)}</codDeptCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codDeptFac)
                            then <codDeptFac>{fn:data($inXml/ns1:Solicitud/cliente/codDeptFac)}</codDeptFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codDistCliente)
                            then <codDistCliente>{fn:data($inXml/ns1:Solicitud/cliente/codDistCliente)}</codDistCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codDistFac)
                            then <codDistFac>{fn:data($inXml/ns1:Solicitud/cliente/codDistFac)}</codDistFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codProvCliente)
                            then <codProvCliente>{fn:data($inXml/ns1:Solicitud/cliente/codProvCliente)}</codProvCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codProvFac)
                            then <codProvFac>{fn:data($inXml/ns1:Solicitud/cliente/codProvFac)}</codProvFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/codigoCuentaFact)
                            then <codigoCuentaFact>{fn:data($inXml/ns1:Solicitud/cliente/codigoCuentaFact)}</codigoCuentaFact>
                            else ()
                        }
                        <comportamientoPago>{fn:data($inXml/ns1:Solicitud/cliente/comportamientoPago)}</comportamientoPago>
                        {
                            if ($inXml/ns1:Solicitud/cliente/contractId)
                            then <contractId>{fn:data($inXml/ns1:Solicitud/cliente/contractId)}</contractId>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/customerIdBSCS)
                            then <customerIdBSCS>{fn:data($inXml/ns1:Solicitud/cliente/customerIdBSCS)}</customerIdBSCS>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/customerIdExt)
                            then <customerIdExt>{fn:data($inXml/ns1:Solicitud/cliente/customerIdExt)}</customerIdExt>
                            else ()
                        }
                        <customerIdInt>{fn:data($inXml/ns1:Solicitud/cliente/customerIdInt)}</customerIdInt>
                        <descuentoCF>{fn:data($inXml/ns1:Solicitud/cliente/descuentoCF)}</descuentoCF>
                        <deudaVencida>{fn:data($inXml/ns1:Solicitud/cliente/deudaVencida)}</deudaVencida>
                        {
                            if ($inXml/ns1:Solicitud/cliente/email)
                            then <email>{fn:data($inXml/ns1:Solicitud/cliente/email)}</email>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/estadoCliente)
                            then <estadoCliente>{fn:data($inXml/ns1:Solicitud/cliente/estadoCliente)}</estadoCliente>
                            else ()
                        }
                        <existeCliente>{fn:data($inXml/ns1:Solicitud/cliente/existeCliente)}</existeCliente>
                        {
                            if ($inXml/ns1:Solicitud/cliente/fecAltaCliente)
                            then <fecAltaCliente>{fn:data($inXml/ns1:Solicitud/cliente/fecAltaCliente)}</fecAltaCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/fecCreaSolicitud)
                            then <fecCreaSolicitud>{fn:data($inXml/ns1:Solicitud/cliente/fecCreaSolicitud)}</fecCreaSolicitud>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/fecNacimiento)
                            then <fecNacimiento>{fn:data($inXml/ns1:Solicitud/cliente/fecNacimiento)}</fecNacimiento>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/fecTransaccion)
                            then <fecTransaccion>{fn:data($inXml/ns1:Solicitud/cliente/fecTransaccion)}</fecTransaccion>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/fechaBonoLA)
                            then <fechaBonoLA>{fn:data($inXml/ns1:Solicitud/cliente/fechaBonoLA)}</fechaBonoLA>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/genero)
                            then <genero>{fn:data($inXml/ns1:Solicitud/cliente/genero)}</genero>
                            else ()
                        }
                        <limiteCreditoDisponible>{fn:data($inXml/ns1:Solicitud/cliente/limiteCreditoDisponible)}</limiteCreditoDisponible>
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomDeptCliente)
                            then <nomDeptCliente>{fn:data($inXml/ns1:Solicitud/cliente/nomDeptCliente)}</nomDeptCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomDeptFac)
                            then <nomDeptFac>{fn:data($inXml/ns1:Solicitud/cliente/nomDeptFac)}</nomDeptFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomDistCliente)
                            then <nomDistCliente>{fn:data($inXml/ns1:Solicitud/cliente/nomDistCliente)}</nomDistCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomDistFac)
                            then <nomDistFac>{fn:data($inXml/ns1:Solicitud/cliente/nomDistFac)}</nomDistFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomProvCliente)
                            then <nomProvCliente>{fn:data($inXml/ns1:Solicitud/cliente/nomProvCliente)}</nomProvCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/nomProvFac)
                            then <nomProvFac>{fn:data($inXml/ns1:Solicitud/cliente/nomProvFac)}</nomProvFac>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/numeroDocumento)
                            then <numeroDocumento>{fn:data($inXml/ns1:Solicitud/cliente/numeroDocumento)}</numeroDocumento>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/operacionPrincipal)
                            then <operacionPrincipal>{fn:data($inXml/ns1:Solicitud/cliente/operacionPrincipal)}</operacionPrincipal>
                            else ()
                        }
                        <pagoPuntual>{fn:data($inXml/ns1:Solicitud/cliente/pagoPuntual)}</pagoPuntual>
                        <riesgoPortacion>{fn:data($inXml/ns1:Solicitud/cliente/riesgoPortacion)}</riesgoPortacion>
                        <scoreInterconex>{fn:data($inXml/ns1:Solicitud/cliente/scoreInterconex)}</scoreInterconex>
                        <scorePropencionBaja>{fn:data($inXml/ns1:Solicitud/cliente/scorePropencionBaja)}</scorePropencionBaja>
                        {
                            if ($inXml/ns1:Solicitud/cliente/segmentoCliente)
                            then <segmentoCliente>{fn:data($inXml/ns1:Solicitud/cliente/segmentoCliente)}</segmentoCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/tipoDocumento)
                            then <tipoDocumento>{fn:data($inXml/ns1:Solicitud/cliente/tipoDocumento)}</tipoDocumento>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/cliente/titular)
                            then <titular>{fn:data($inXml/ns1:Solicitud/cliente/titular)}</titular>
                            else ()
                        }
                    </cliente>
                else ()
            }
            {
                if ($inXml/ns1:Solicitud/equipo)
                then 
                    <equipo>
                        <cuotasEquipo>{fn:data($inXml/ns1:Solicitud/equipo/cuotasEquipo)}</cuotasEquipo>
                        <empresaAfiliada>{fn:data($inXml/ns1:Solicitud/equipo/empresaAfiliada)}</empresaAfiliada>
                        {
                            if ($inXml/ns1:Solicitud/equipo/marcaEquipo)
                            then <marcaEquipo>{fn:data($inXml/ns1:Solicitud/equipo/marcaEquipo)}</marcaEquipo>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/equipo/modeloEquipo)
                            then <modeloEquipo>{fn:data($inXml/ns1:Solicitud/equipo/modeloEquipo)}</modeloEquipo>
                            else ()
                        }
                        <precioVentaEquipoFin>{fn:data($inXml/ns1:Solicitud/equipo/precioVentaEquipoFin)}</precioVentaEquipoFin>
                        <precioVentaEquipoInicio>{fn:data($inXml/ns1:Solicitud/equipo/precioVentaEquipoInicio)}</precioVentaEquipoInicio>
                    </equipo>
                else ()
            }
            {
                for $lineas in $inXml/ns1:Solicitud/lineas
                return 
                <lineas>
                    <antiguedadLinea>{fn:data($lineas/antiguedadLinea)}</antiguedadLinea>
                    <aplicaFullClaro>{fn:data($lineas/aplicaFullClaro)}</aplicaFullClaro>
                    <aplicableParaDesc>{fn:data($lineas/aplicableParaDesc)}</aplicableParaDesc>
                    {
                        for $bonos in $lineas/bonos
                        return 
                        <bonos>{fn:data($bonos)}</bonos>
                    }
                    {
                        for $bundles in $lineas/bundles
                        return 
                        <bundles>
                            {
                                if ($bundles/accionEjecutar)
                                then <accionEjecutar>{fn:data($bundles/accionEjecutar)}</accionEjecutar>
                                else ()
                            }
                            {
                                if ($bundles/bonoDesc)
                                then <bonoDesc>{fn:data($bundles/bonoDesc)}</bonoDesc>
                                else ()
                            }
                            <bonoID>{fn:data($bundles/bonoID)}</bonoID>
                            {
                                if ($bundles/categoriaBono)
                                then <categoriaBono>{fn:data($bundles/categoriaBono)}</categoriaBono>
                                else ()
                            }
                            {
                                if ($bundles/codExclusion)
                                then <codExclusion>{fn:data($bundles/codExclusion)}</codExclusion>
                                else ()
                            }
                            {
                                if ($bundles/descTipoBonoRetencion)
                                then <descTipoBonoRetencion>{fn:data($bundles/descTipoBonoRetencion)}</descTipoBonoRetencion>
                                else ()
                            }
                            {
                                if ($bundles/descuento)
                                then <descuento>{fn:data($bundles/descuento)}</descuento>
                                else ()
                            }
                            {
                                if ($bundles/estadoBono)
                                then <estadoBono>{fn:data($bundles/estadoBono)}</estadoBono>
                                else ()
                            }
                            {
                                if ($bundles/estadoProgramacion)
                                then <estadoProgramacion>{fn:data($bundles/estadoProgramacion)}</estadoProgramacion>
                                else ()
                            }
                            {
                                if ($bundles/fechaFin)
                                then <fechaFin>{fn:data($bundles/fechaFin)}</fechaFin>
                                else ()
                            }
                            {
                                if ($bundles/fechaInicio)
                                then <fechaInicio>{fn:data($bundles/fechaInicio)}</fechaInicio>
                                else ()
                            }
                            {
                                if ($bundles/fechaNuevaFin)
                                then <fechaNuevaFin>{fn:data($bundles/fechaNuevaFin)}</fechaNuevaFin>
                                else ()
                            }
                            {
                                if ($bundles/grupoBono)
                                then <grupoBono>{fn:data($bundles/grupoBono)}</grupoBono>
                                else ()
                            }
                            {
                                if ($bundles/id)
                                then <id>{fn:data($bundles/id)}</id>
                                else ()
                            }
                            {
                                if ($bundles/idSga)
                                then <idSga>{fn:data($bundles/idSga)}</idSga>
                                else ()
                            }
                            {
                                if ($bundles/name)
                                then <name>{fn:data($bundles/name)}</name>
                                else ()
                            }
                            {
                                if ($bundles/observacion)
                                then <observacion>{fn:data($bundles/observacion)}</observacion>
                                else ()
                            }
                            {
                                if ($bundles/PO)
                                then <PO>{fn:data($bundles/PO)}</PO>
                                else ()
                            }
                            {
                                if ($bundles/POServAdicional)
                                then <POServAdicional>{fn:data($bundles/POServAdicional)}</POServAdicional>
                                else ()
                            }
                            <periodo>{fn:data($bundles/periodo)}</periodo>
                            {
                                if ($bundles/plataforma)
                                then <plataforma>{fn:data($bundles/plataforma)}</plataforma>
                                else ()
                            }
                            <prioridad>{fn:data($bundles/prioridad)}</prioridad>
                            {
                                if ($bundles/tipoDescuento)
                                then <tipoDescuento>{fn:data($bundles/tipoDescuento)}</tipoDescuento>
                                else ()
                            }
                            <velocidad>{fn:data($bundles/velocidad)}</velocidad>
                        </bundles>
                    }
                    {
                        if ($lineas/campania)
                        then <campania>{fn:data($lineas/campania)}</campania>
                        else ()
                    }
                    <cantidadPortadoras>{fn:data($lineas/cantidadPortadoras)}</cantidadPortadoras>
                    <cargoFijoLineaBaseOld>{fn:data($lineas/cargoFijoLineaBaseOld)}</cargoFijoLineaBaseOld>
                    <cargoFijoPlanDestino>{fn:data($lineas/cargoFijoPlanDestino)}</cargoFijoPlanDestino>
                    <cargoFijoPlanOrigen>{fn:data($lineas/cargoFijoPlanOrigen)}</cargoFijoPlanOrigen>
                    {
                        if ($lineas/casoEspecial)
                        then <casoEspecial>{fn:data($lineas/casoEspecial)}</casoEspecial>
                        else ()
                    }
                    <cicloFact>{fn:data($lineas/cicloFact)}</cicloFact>
                    {
                        if ($lineas/codigoCampania)
                        then <codigoCampania>{fn:data($lineas/codigoCampania)}</codigoCampania>
                        else ()
                    }
                    {
                        if ($lineas/DOCSIS)
                        then <DOCSIS>{fn:data($lineas/DOCSIS)}</DOCSIS>
                        else ()
                    }
                    {
                        if ($lineas/descripcionTipoBono)
                        then <descripcionTipoBono>{fn:data($lineas/descripcionTipoBono)}</descripcionTipoBono>
                        else ()
                    }
                    <descuentoCF>{fn:data($lineas/descuentoCF)}</descuentoCF>
                    <duplicaTusMegas>{fn:data($lineas/duplicaTusMegas)}</duplicaTusMegas>
                    {
                        if ($lineas/estadoLinea)
                        then <estadoLinea>{fn:data($lineas/estadoLinea)}</estadoLinea>
                        else ()
                    }
                    {
                        if ($lineas/fecInicioContrato)
                        then <fecInicioContrato>{fn:data($lineas/fecInicioContrato)}</fecInicioContrato>
                        else ()
                    }
                    {
                        if ($lineas/fechaActivacion)
                        then <fechaActivacion>{fn:data($lineas/fechaActivacion)}</fechaActivacion>
                        else ()
                    }
                    {
                        if ($lineas/finCampania)
                        then <finCampania>{fn:data($lineas/finCampania)}</finCampania>
                        else ()
                    }
                    {
                        if ($lineas/idTipoBono)
                        then <idTipoBono>{fn:data($lineas/idTipoBono)}</idTipoBono>
                        else ()
                    }
                    {
                        if ($lineas/inicioCampania)
                        then <inicioCampania>{fn:data($lineas/inicioCampania)}</inicioCampania>
                        else ()
                    }
                    {
                        if ($lineas/linea)
                        then <linea>{fn:data($lineas/linea)}</linea>
                        else ()
                    }
                    {
                        if ($lineas/lineaCombo)
                        then <lineaCombo>{fn:data($lineas/lineaCombo)}</lineaCombo>
                        else ()
                    }
                    <minimoLinea>{fn:data($lineas/minimoLinea)}</minimoLinea>
                    {
                        if ($lineas/modalidadPago)
                        then <modalidadPago>{fn:data($lineas/modalidadPago)}</modalidadPago>
                        else ()
                    }
                    {
                        if ($lineas/nombre)
                        then <nombre>{fn:data($lineas/nombre)}</nombre>
                        else ()
                    }
                    {
                        if ($lineas/operacionOrigen)
                        then <operacionOrigen>{fn:data($lineas/operacionOrigen)}</operacionOrigen>
                        else ()
                    }
                    {
                        if ($lineas/POVelocidadBase)
                        then <POVelocidadBase>{fn:data($lineas/POVelocidadBase)}</POVelocidadBase>
                        else ()
                    }
                    {
                        if ($lineas/planBase)
                        then <planBase>{fn:data($lineas/planBase)}</planBase>
                        else ()
                    }
                    {
                        if ($lineas/planFinal)
                        then <planFinal>{fn:data($lineas/planFinal)}</planFinal>
                        else ()
                    }
                    {
                        if ($lineas/planServicio)
                        then <planServicio>{fn:data($lineas/planServicio)}</planServicio>
                        else ()
                    }
                    {
                        if ($lineas/plataforma)
                        then <plataforma>{fn:data($lineas/plataforma)}</plataforma>
                        else ()
                    }
                    <plazoContrato>{fn:data($lineas/plazoContrato)}</plazoContrato>
                    {
                        if ($lineas/poFamilia)
                        then <poFamilia>{fn:data($lineas/poFamilia)}</poFamilia>
                        else ()
                    }
                    {
                        if ($lineas/poIdDestino)
                        then <poIdDestino>{fn:data($lineas/poIdDestino)}</poIdDestino>
                        else ()
                    }
                    {
                        if ($lineas/poIdOrigen)
                        then <poIdOrigen>{fn:data($lineas/poIdOrigen)}</poIdOrigen>
                        else ()
                    }
                    {
                        if ($lineas/poNameDestino)
                        then <poNameDestino>{fn:data($lineas/poNameDestino)}</poNameDestino>
                        else ()
                    }
                    {
                        if ($lineas/poNameOrigen)
                        then <poNameOrigen>{fn:data($lineas/poNameOrigen)}</poNameOrigen>
                        else ()
                    }
                    {
                        if ($lineas/productoFijoAContrar)
                        then <productoFijoAContrar>{fn:data($lineas/productoFijoAContrar)}</productoFijoAContrar>
                        else ()
                    }
                    {
                        if ($lineas/servicioAdicional)
                        then 
                            <servicioAdicional>
                                <aplicableParaBono>{fn:data($lineas/servicioAdicional/aplicableParaBono)}</aplicableParaBono>
                                <cfServ>{fn:data($lineas/servicioAdicional/cfServ)}</cfServ>
                                {
                                    if ($lineas/servicioAdicional/descServ)
                                    then <descServ>{fn:data($lineas/servicioAdicional/descServ)}</descServ>
                                    else ()
                                }
                                {
                                    if ($lineas/servicioAdicional/estado)
                                    then <estado>{fn:data($lineas/servicioAdicional/estado)}</estado>
                                    else ()
                                }
                                {
                                    if ($lineas/servicioAdicional/idServ)
                                    then <idServ>{fn:data($lineas/servicioAdicional/idServ)}</idServ>
                                    else ()
                                }
                            </servicioAdicional>
                        else ()
                    }
                    {
                        if ($lineas/servicioBanda)
                        then <servicioBanda>{fn:data($lineas/servicioBanda)}</servicioBanda>
                        else ()
                    }
                    {
                        if ($lineas/tienda)
                        then <tienda>{fn:data($lineas/tienda)}</tienda>
                        else ()
                    }
                    {
                        if ($lineas/tipoOperacion)
                        then <tipoOperacion>{fn:data($lineas/tipoOperacion)}</tipoOperacion>
                        else ()
                    }
                    {
                        if ($lineas/tipoProducto)
                        then <tipoProducto>{fn:data($lineas/tipoProducto)}</tipoProducto>
                        else ()
                    }
                    {
                        if ($lineas/tipoSuscripcion)
                        then <tipoSuscripcion>{fn:data($lineas/tipoSuscripcion)}</tipoSuscripcion>
                        else ()
                    }
                    {
                        if ($lineas/tipoTecnologia)
                        then <tipoTecnologia>{fn:data($lineas/tipoTecnologia)}</tipoTecnologia>
                        else ()
                    }
                    {
                        if ($lineas/tope)
                        then <tope>{fn:data($lineas/tope)}</tope>
                        else ()
                    }
                    {
                        if ($lineas/variableRecarga)
                        then <variableRecarga>{fn:data($lineas/variableRecarga)}</variableRecarga>
                        else ()
                    }
                    <vigenciaPlan>{fn:data($lineas/vigenciaPlan)}</vigenciaPlan>
                </lineas>
            }
            {
                if ($inXml/ns1:Solicitud/operacion)
                then 
                    <operacion>
                        <antiguedadTipificacion>{fn:data($inXml/ns1:Solicitud/operacion/antiguedadTipificacion)}</antiguedadTipificacion>
                        {
                            if ($inXml/ns1:Solicitud/operacion/canal)
                            then <canal>{fn:data($inXml/ns1:Solicitud/operacion/canal)}</canal>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/codDeptPv)
                            then <codDeptPv>{fn:data($inXml/ns1:Solicitud/operacion/codDeptPv)}</codDeptPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/codDistPv)
                            then <codDistPv>{fn:data($inXml/ns1:Solicitud/operacion/codDistPv)}</codDistPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/codDrovPv)
                            then <codDrovPv>{fn:data($inXml/ns1:Solicitud/operacion/codDrovPv)}</codDrovPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/codigoTipificacion)
                            then <codigoTipificacion>{fn:data($inXml/ns1:Solicitud/operacion/codigoTipificacion)}</codigoTipificacion>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/entidad)
                            then <entidad>{fn:data($inXml/ns1:Solicitud/operacion/entidad)}</entidad>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/fecTransaccion)
                            then <fecTransaccion>{fn:data($inXml/ns1:Solicitud/operacion/fecTransaccion)}</fecTransaccion>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/fechaVenta)
                            then <fechaVenta>{fn:data($inXml/ns1:Solicitud/operacion/fechaVenta)}</fechaVenta>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/modalidadVenta)
                            then <modalidadVenta>{fn:data($inXml/ns1:Solicitud/operacion/modalidadVenta)}</modalidadVenta>
                            else ()
                        }
                        <montoRecarga>{fn:data($inXml/ns1:Solicitud/operacion/montoRecarga)}</montoRecarga>
                        {
                            if ($inXml/ns1:Solicitud/operacion/nomDeptPv)
                            then <nomDeptPv>{fn:data($inXml/ns1:Solicitud/operacion/nomDeptPv)}</nomDeptPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/nomDistPv)
                            then <nomDistPv>{fn:data($inXml/ns1:Solicitud/operacion/nomDistPv)}</nomDistPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/nomProvPv)
                            then <nomProvPv>{fn:data($inXml/ns1:Solicitud/operacion/nomProvPv)}</nomProvPv>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/PDV)
                            then <PDV>{fn:data($inXml/ns1:Solicitud/operacion/PDV)}</PDV>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/pdvSinSistema)
                            then <pdvSinSistema>{fn:data($inXml/ns1:Solicitud/operacion/pdvSinSistema)}</pdvSinSistema>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/shoppingCartId)
                            then <shoppingCartId>{fn:data($inXml/ns1:Solicitud/operacion/shoppingCartId)}</shoppingCartId>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/sistema)
                            then <sistema>{fn:data($inXml/ns1:Solicitud/operacion/sistema)}</sistema>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/tipificacion)
                            then <tipificacion>{fn:data($inXml/ns1:Solicitud/operacion/tipificacion)}</tipificacion>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/tipo)
                            then <tipo>{fn:data($inXml/ns1:Solicitud/operacion/tipo)}</tipo>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/tipoDeEntrega)
                            then <tipoDeEntrega>{fn:data($inXml/ns1:Solicitud/operacion/tipoDeEntrega)}</tipoDeEntrega>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/operacion/transaccion)
                            then <transaccion>{fn:data($inXml/ns1:Solicitud/operacion/transaccion)}</transaccion>
                            else ()
                        }
                    </operacion>
                else ()
            }
            {
                if ($inXml/ns1:Solicitud/otros)
                then 
                    <otros>
                        {
                            if ($inXml/ns1:Solicitud/otros/duplicaTusMegas)
                            then <duplicaTusMegas>{fn:data($inXml/ns1:Solicitud/otros/duplicaTusMegas)}</duplicaTusMegas>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/otros/flgCondPago)
                            then <flgCondPago>{fn:data($inXml/ns1:Solicitud/otros/flgCondPago)}</flgCondPago>
                            else ()
                        }
                        {
                            for $listaServiciosAdicionales in $inXml/ns1:Solicitud/otros/listaServiciosAdicionales
                            return 
                            <listaServiciosAdicionales>{fn:data($listaServiciosAdicionales)}</listaServiciosAdicionales>
                        }
                        {
                            if ($inXml/ns1:Solicitud/otros/modalidadVenta)
                            then <modalidadVenta>{fn:data($inXml/ns1:Solicitud/otros/modalidadVenta)}</modalidadVenta>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/otros/poID)
                            then <poID>{fn:data($inXml/ns1:Solicitud/otros/poID)}</poID>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/otros/vigencia)
                            then <vigencia>{fn:data($inXml/ns1:Solicitud/otros/vigencia)}</vigencia>
                            else ()
                        }
                    </otros>
                else ()
            }
            {
                if ($inXml/ns1:Solicitud/traficoLinea)
                then 
                    <traficoLinea>
                        {
                            if ($inXml/ns1:Solicitud/traficoLinea/autosaturado)
                            then <autosaturado>{fn:data($inXml/ns1:Solicitud/traficoLinea/autosaturado)}</autosaturado>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/traficoLinea/centroPobladoConsumoCliente)
                            then <centroPobladoConsumoCliente>{fn:data($inXml/ns1:Solicitud/traficoLinea/centroPobladoConsumoCliente)}</centroPobladoConsumoCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/traficoLinea/departamentoConsumoCliente)
                            then <departamentoConsumoCliente>{fn:data($inXml/ns1:Solicitud/traficoLinea/departamentoConsumoCliente)}</departamentoConsumoCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/traficoLinea/distritoConsumoCliente)
                            then <distritoConsumoCliente>{fn:data($inXml/ns1:Solicitud/traficoLinea/distritoConsumoCliente)}</distritoConsumoCliente>
                            else ()
                        }
                        {
                            if ($inXml/ns1:Solicitud/traficoLinea/provinciaConsumoCliente)
                            then <provinciaConsumoCliente>{fn:data($inXml/ns1:Solicitud/traficoLinea/provinciaConsumoCliente)}</provinciaConsumoCliente>
                            else ()
                        }
                    </traficoLinea>
                else ()
            }
        </ns1:Solicitud>
    </ns1:Request>
};

local:func($inXml)