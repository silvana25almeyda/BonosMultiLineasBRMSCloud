xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns1="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet";
(:: import schema at "../../../../CON_BonosMultiLineasBRMSDecision/CON_BonosMultiLineasBRMSDecision/Resources/WSDL/ClaroBonosMultiLineasRuleSet.wsdl" ::)

declare namespace par = "http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";

declare variable $inXml as element() (:: schema-element(ns1:ClaroBonosMultiLineasRuleSetRequest) ::) external;

declare function local:func($inXml as element() (:: schema-element(ns1:ClaroBonosMultiLineasRuleSetRequest) ::)) as element() (:: schema-element(ns1:ClaroBonosMultiLineasRuleSetRequest) ::) {
    <ns1:ClaroBonosMultiLineasRuleSetRequest>
        <ns1:DecisionID>{fn:data($inXml/ns1:DecisionID)}</ns1:DecisionID>
        <par:Solicitud>
            <Solicitud>
                <cliente>
                    <antiguedadCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/antiguedadCliente)}</antiguedadCliente>
                    <billingAccount>{fn:data($inXml/par:Solicitud/Solicitud/cliente/billingAccount)}</billingAccount>
                    <candidatoFullClaro>{fn:data($inXml/par:Solicitud/Solicitud/cliente/candidatoFullClaro)}</candidatoFullClaro>
                    <cantLineaNewDia>{fn:data($inXml/par:Solicitud/Solicitud/cliente/cantLineaNewDia)}</cantLineaNewDia>
                    <cargoFijoInicial>{fn:data($inXml/par:Solicitud/Solicitud/cliente/cargoFijoInicial)}</cargoFijoInicial>
                    <cicloFact>{fn:data($inXml/par:Solicitud/Solicitud/cliente/cicloFact)}</cicloFact>
                    <clienteFullClaro>{fn:data($inXml/par:Solicitud/Solicitud/cliente/clienteFullClaro)}</clienteFullClaro>
                    <codDeptCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codDeptCliente)}</codDeptCliente>
                    <codDeptFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codDeptFac)}</codDeptFac>
                    <codDistCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codDistCliente)}</codDistCliente>
                    <codDistFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codDistFac)}</codDistFac>
                    <codProvCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codProvCliente)}</codProvCliente>
                    <codProvFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codProvFac)}</codProvFac>
                    <codigoCuentaFact>{fn:data($inXml/par:Solicitud/Solicitud/cliente/codigoCuentaFact)}</codigoCuentaFact>
                    <comportamientoPago>{fn:data($inXml/par:Solicitud/Solicitud/cliente/comportamientoPago)}</comportamientoPago>
                    <contractId>{fn:data($inXml/par:Solicitud/Solicitud/cliente/contractId)}</contractId>
                    <customerIdBSCS>{fn:data($inXml/par:Solicitud/Solicitud/cliente/customerIdBSCS)}</customerIdBSCS>
                    <customerIdExt>{fn:data($inXml/par:Solicitud/Solicitud/cliente/customerIdExt)}</customerIdExt>
                    <customerIdInt>{fn:data($inXml/par:Solicitud/Solicitud/cliente/customerIdInt)}</customerIdInt>
                    <descuentoCF>{fn:data($inXml/par:Solicitud/Solicitud/cliente/descuentoCF)}</descuentoCF>
                    <deudaVencida>{fn:data($inXml/par:Solicitud/Solicitud/cliente/deudaVencida)}</deudaVencida>
                    <email>{fn:data($inXml/par:Solicitud/Solicitud/cliente/email)}</email>
                    <estadoCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/estadoCliente)}</estadoCliente>
                    <existeCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/existeCliente)}</existeCliente>
                    {
                        if ($inXml/par:Solicitud/Solicitud/cliente/fecAltaCliente)
                        then <fecAltaCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/fecAltaCliente)}</fecAltaCliente>
                        else ()
                    }
                    {
                        if ($inXml/par:Solicitud/Solicitud/cliente/fecCreaSolicitud)
                        then <fecCreaSolicitud>{fn:data($inXml/par:Solicitud/Solicitud/cliente/fecCreaSolicitud)}</fecCreaSolicitud>
                        else ()
                    }
                    {
                        if ($inXml/par:Solicitud/Solicitud/cliente/fecNacimiento)
                        then <fecNacimiento>{fn:data($inXml/par:Solicitud/Solicitud/cliente/fecNacimiento)}</fecNacimiento>
                        else ()
                    }
                    {
                        if ($inXml/par:Solicitud/Solicitud/cliente/fecTransaccion)
                        then <fecTransaccion>{fn:data($inXml/par:Solicitud/Solicitud/cliente/fecTransaccion)}</fecTransaccion>
                        else ()
                    }
                    {
                        if ($inXml/par:Solicitud/Solicitud/cliente/fechaBonoLA)
                        then <fechaBonoLA>{fn:data($inXml/par:Solicitud/Solicitud/cliente/fechaBonoLA)}</fechaBonoLA>
                        else ()
                    }
                    <genero>{fn:data($inXml/par:Solicitud/Solicitud/cliente/genero)}</genero>
                    <limiteCreditoDisponible>{fn:data($inXml/par:Solicitud/Solicitud/cliente/limiteCreditoDisponible)}</limiteCreditoDisponible>
                    <nomDeptCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomDeptCliente)}</nomDeptCliente>
                    <nomDeptFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomDeptFac)}</nomDeptFac>
                    <nomDistCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomDistCliente)}</nomDistCliente>
                    <nomDistFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomDistFac)}</nomDistFac>
                    <nomProvCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomProvCliente)}</nomProvCliente>
                    <nomProvFac>{fn:data($inXml/par:Solicitud/Solicitud/cliente/nomProvFac)}</nomProvFac>
                    <numeroDocumento>{fn:data($inXml/par:Solicitud/Solicitud/cliente/numeroDocumento)}</numeroDocumento>
                    <operacionPrincipal>{fn:data($inXml/par:Solicitud/Solicitud/cliente/operacionPrincipal)}</operacionPrincipal>
                    <pagoPuntual>{fn:data($inXml/par:Solicitud/Solicitud/cliente/pagoPuntual)}</pagoPuntual>
                    <riesgoPortacion>{fn:data($inXml/par:Solicitud/Solicitud/cliente/riesgoPortacion)}</riesgoPortacion>
                    <scoreInterconex>{fn:data($inXml/par:Solicitud/Solicitud/cliente/scoreInterconex)}</scoreInterconex>
                    <scorePropencionBaja>{fn:data($inXml/par:Solicitud/Solicitud/cliente/scorePropencionBaja)}</scorePropencionBaja>
                    <segmentoCliente>{fn:data($inXml/par:Solicitud/Solicitud/cliente/segmentoCliente)}</segmentoCliente>
                    <tipoDocumento>{fn:data($inXml/par:Solicitud/Solicitud/cliente/tipoDocumento)}</tipoDocumento>
                    <titular>{fn:data($inXml/par:Solicitud/Solicitud/cliente/titular)}</titular>
                </cliente>
                <equipo>
                    <cuotasEquipo>{fn:data($inXml/par:Solicitud/Solicitud/equipo/cuotasEquipo)}</cuotasEquipo>
                    <empresaAfiliada>{fn:data($inXml/par:Solicitud/Solicitud/equipo/empresaAfiliada)}</empresaAfiliada>
                    <marcaEquipo>{fn:data($inXml/par:Solicitud/Solicitud/equipo/marcaEquipo)}</marcaEquipo>
                    <modeloEquipo>{fn:data($inXml/par:Solicitud/Solicitud/equipo/modeloEquipo)}</modeloEquipo>
                    <precioVentaEquipoFin>{fn:data($inXml/par:Solicitud/Solicitud/equipo/precioVentaEquipoFin)}</precioVentaEquipoFin>
                    <precioVentaEquipoInicio>{fn:data($inXml/par:Solicitud/Solicitud/equipo/precioVentaEquipoInicio)}</precioVentaEquipoInicio>
                </equipo>
                {
                    for $lineas in $inXml/par:Solicitud/Solicitud/lineas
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
                                <accionEjecutar>{fn:data($bundles/accionEjecutar)}</accionEjecutar>
                                <bonoDesc>{fn:data($bundles/bonoDesc)}</bonoDesc>
                                <bonoID>{fn:data($bundles/bonoID)}</bonoID>
                                <categoriaBono>{fn:data($bundles/categoriaBono)}</categoriaBono>
                                <codExclusion>{fn:data($bundles/codExclusion)}</codExclusion>
                                <descTipoBonoRetencion>{fn:data($bundles/descTipoBonoRetencion)}</descTipoBonoRetencion>
                                <descuento>{fn:data($bundles/descuento)}</descuento>
                                <estadoBono>{fn:data($bundles/estadoBono)}</estadoBono>
                                <estadoProgramacion>{fn:data($bundles/estadoProgramacion)}</estadoProgramacion>
                                <fechaFin>{fn:data($bundles/fechaFin)}</fechaFin>
                                <fechaInicio>{fn:data($bundles/fechaInicio)}</fechaInicio>
                                <fechaNuevaFin>{fn:data($bundles/fechaNuevaFin)}</fechaNuevaFin>
                                <grupoBono>{fn:data($bundles/grupoBono)}</grupoBono>
                                <id>{fn:data($bundles/id)}</id>
                                <idSga>{fn:data($bundles/idSga)}</idSga>
                                <name>{fn:data($bundles/name)}</name>
                                <observacion>{fn:data($bundles/observacion)}</observacion>
                                <PO>{fn:data($bundles/PO)}</PO>
                                <POServAdicional>{fn:data($bundles/POServAdicional)}</POServAdicional>
                                <periodo>{fn:data($bundles/periodo)}</periodo>
                                <plataforma>{fn:data($bundles/plataforma)}</plataforma>
                                <prioridad>{fn:data($bundles/prioridad)}</prioridad>
                                <tipoDescuento>{fn:data($bundles/tipoDescuento)}</tipoDescuento>
                                <velocidad>{fn:data($bundles/velocidad)}</velocidad>
                            </bundles>
                        }
                        <campania>{fn:data($lineas/campania)}</campania>
                        <cantidadPortadoras>{fn:data($lineas/cantidadPortadoras)}</cantidadPortadoras>
                        <cargoFijoLineaBaseOld>{fn:data($lineas/cargoFijoLineaBaseOld)}</cargoFijoLineaBaseOld>
                        <cargoFijoPlanDestino>{fn:data($lineas/cargoFijoPlanDestino)}</cargoFijoPlanDestino>
                        <cargoFijoPlanOrigen>{fn:data($lineas/cargoFijoPlanOrigen)}</cargoFijoPlanOrigen>
                        <casoEspecial>{fn:data($lineas/casoEspecial)}</casoEspecial>
                        <cicloFact>{fn:data($lineas/cicloFact)}</cicloFact>
                        <codigoCampania>{fn:data($lineas/codigoCampania)}</codigoCampania>
                        <DOCSIS>{fn:data($lineas/DOCSIS)}</DOCSIS>
                        {
                            if ($lineas/descripcionTipoBono)
                            then <descripcionTipoBono>{fn:data($lineas/descripcionTipoBono)}</descripcionTipoBono>
                            else ()
                        }
                        <descuentoCF>{fn:data($lineas/descuentoCF)}</descuentoCF>
                        <duplicaTusMegas>{fn:data($lineas/duplicaTusMegas)}</duplicaTusMegas>
                        <estadoLinea>{fn:data($lineas/estadoLinea)}</estadoLinea>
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
                        <linea>{fn:data($lineas/linea)}</linea>
                        {
                            if ($lineas/lineaCombo)
                            then <lineaCombo>{fn:data($lineas/lineaCombo)}</lineaCombo>
                            else ()
                        }
                        <minimoLinea>{fn:data($lineas/minimoLinea)}</minimoLinea>
                        <modalidadPago>{fn:data($lineas/modalidadPago)}</modalidadPago>
                        <nombre>{fn:data($lineas/nombre)}</nombre>
                        <operacionOrigen>{fn:data($lineas/operacionOrigen)}</operacionOrigen>
                        <POVelocidadBase>{fn:data($lineas/POVelocidadBase)}</POVelocidadBase>
                        <planBase>{fn:data($lineas/planBase)}</planBase>
                        <planFinal>{fn:data($lineas/planFinal)}</planFinal>
                        <planServicio>{fn:data($lineas/planServicio)}</planServicio>
                        <plataforma>{fn:data($lineas/plataforma)}</plataforma>
                        <plazoContrato>{fn:data($lineas/plazoContrato)}</plazoContrato>
                        <poFamilia>{fn:data($lineas/poFamilia)}</poFamilia>
                        <poIdDestino>{fn:data($lineas/poIdDestino)}</poIdDestino>
                        <poIdOrigen>{fn:data($lineas/poIdOrigen)}</poIdOrigen>
                        <poNameDestino>{fn:data($lineas/poNameDestino)}</poNameDestino>
                        <poNameOrigen>{fn:data($lineas/poNameOrigen)}</poNameOrigen>
                        <productoFijoAContrar>{fn:data($lineas/productoFijoAContrar)}</productoFijoAContrar>
                        <servicioAdicional>
                            <aplicableParaBono>{fn:data($lineas/servicioAdicional/aplicableParaBono)}</aplicableParaBono>
                            <cfServ>{fn:data($lineas/servicioAdicional/cfServ)}</cfServ>
                            <descServ>{fn:data($lineas/servicioAdicional/descServ)}</descServ>
                            <estado>{fn:data($lineas/servicioAdicional/estado)}</estado>
                            <idServ>{fn:data($lineas/servicioAdicional/idServ)}</idServ>
                        </servicioAdicional>
                        <servicioBanda>{fn:data($lineas/servicioBanda)}</servicioBanda>
                        <tienda>{fn:data($lineas/tienda)}</tienda>
                        <tipoOperacion>{fn:data($lineas/tipoOperacion)}</tipoOperacion>
                        <tipoProducto>{fn:data($lineas/tipoProducto)}</tipoProducto>
                        <tipoSuscripcion>{fn:data($lineas/tipoSuscripcion)}</tipoSuscripcion>
                        <tipoTecnologia>{fn:data($lineas/tipoTecnologia)}</tipoTecnologia>
                        <tope>{fn:data($lineas/tope)}</tope>
                        <variableRecarga>{fn:data($lineas/variableRecarga)}</variableRecarga>
                        <vigenciaPlan>{fn:data($lineas/vigenciaPlan)}</vigenciaPlan>
                    </lineas>
                }
                <operacion>
                    <antiguedadTipificacion>{fn:data($inXml/par:Solicitud/Solicitud/operacion/antiguedadTipificacion)}</antiguedadTipificacion>
                    <canal>{fn:data($inXml/par:Solicitud/Solicitud/operacion/canal)}</canal>
                    <codDeptPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/codDeptPv)}</codDeptPv>
                    <codDistPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/codDistPv)}</codDistPv>
                    <codDrovPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/codDrovPv)}</codDrovPv>
                    <codigoTipificacion>{fn:data($inXml/par:Solicitud/Solicitud/operacion/codigoTipificacion)}</codigoTipificacion>
                    <entidad>{fn:data($inXml/par:Solicitud/Solicitud/operacion/entidad)}</entidad>
                    {
                        if ($inXml/par:Solicitud/Solicitud/operacion/fecTransaccion)
                        then <fecTransaccion>{fn:data($inXml/par:Solicitud/Solicitud/operacion/fecTransaccion)}</fecTransaccion>
                        else ()
                    }
                    {
                        if ($inXml/par:Solicitud/Solicitud/operacion/fechaVenta)
                        then <fechaVenta>{fn:data($inXml/par:Solicitud/Solicitud/operacion/fechaVenta)}</fechaVenta>
                        else ()
                    }
                    <modalidadVenta>{fn:data($inXml/par:Solicitud/Solicitud/operacion/modalidadVenta)}</modalidadVenta>
                    <montoRecarga>{fn:data($inXml/par:Solicitud/Solicitud/operacion/montoRecarga)}</montoRecarga>
                    <nomDeptPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/nomDeptPv)}</nomDeptPv>
                    <nomDistPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/nomDistPv)}</nomDistPv>
                    <nomProvPv>{fn:data($inXml/par:Solicitud/Solicitud/operacion/nomProvPv)}</nomProvPv>
                    <PDV>{fn:data($inXml/par:Solicitud/Solicitud/operacion/PDV)}</PDV>
                    <pdvSinSistema>{fn:data($inXml/par:Solicitud/Solicitud/operacion/pdvSinSistema)}</pdvSinSistema>
                    <shoppingCartId>{fn:data($inXml/par:Solicitud/Solicitud/operacion/shoppingCartId)}</shoppingCartId>
                    <sistema>{fn:data($inXml/par:Solicitud/Solicitud/operacion/sistema)}</sistema>
                    <tipificacion>{fn:data($inXml/par:Solicitud/Solicitud/operacion/tipificacion)}</tipificacion>
                    {
                        if ($inXml/par:Solicitud/Solicitud/operacion/tipo)
                        then <tipo>{fn:data($inXml/par:Solicitud/Solicitud/operacion/tipo)}</tipo>
                        else ()
                    }
                    <tipoDeEntrega>{fn:data($inXml/par:Solicitud/Solicitud/operacion/tipoDeEntrega)}</tipoDeEntrega>
                    <transaccion>{fn:data($inXml/par:Solicitud/Solicitud/operacion/transaccion)}</transaccion>
                </operacion>
                <otros>
                    <duplicaTusMegas>{fn:data($inXml/par:Solicitud/Solicitud/otros/duplicaTusMegas)}</duplicaTusMegas>
                    <flgCondPago>{fn:data($inXml/par:Solicitud/Solicitud/otros/flgCondPago)}</flgCondPago>
                    {
                        for $listaServiciosAdicionales in $inXml/par:Solicitud/Solicitud/otros/listaServiciosAdicionales
                        return 
                        <listaServiciosAdicionales>{fn:data($listaServiciosAdicionales)}</listaServiciosAdicionales>
                    }
                    <modalidadVenta>{fn:data($inXml/par:Solicitud/Solicitud/otros/modalidadVenta)}</modalidadVenta>
                    <poID>{fn:data($inXml/par:Solicitud/Solicitud/otros/poID)}</poID>
                    <vigencia>{fn:data($inXml/par:Solicitud/Solicitud/otros/vigencia)}</vigencia>
                </otros>
                <traficoLinea>
                    <autosaturado>{fn:data($inXml/par:Solicitud/Solicitud/traficoLinea/autosaturado)}</autosaturado>
                    <centroPobladoConsumoCliente>{fn:data($inXml/par:Solicitud/Solicitud/traficoLinea/centroPobladoConsumoCliente)}</centroPobladoConsumoCliente>
                    <departamentoConsumoCliente>{fn:data($inXml/par:Solicitud/Solicitud/traficoLinea/departamentoConsumoCliente)}</departamentoConsumoCliente>
                    <distritoConsumoCliente>{fn:data($inXml/par:Solicitud/Solicitud/traficoLinea/distritoConsumoCliente)}</distritoConsumoCliente>
                    <provinciaConsumoCliente>{fn:data($inXml/par:Solicitud/Solicitud/traficoLinea/provinciaConsumoCliente)}</provinciaConsumoCliente>
                </traficoLinea>
            </Solicitud>
        </par:Solicitud>
    </ns1:ClaroBonosMultiLineasRuleSetRequest>
};

local:func($inXml)
