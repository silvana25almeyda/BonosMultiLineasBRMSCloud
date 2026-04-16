xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace clar="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet";
(:: import schema at "../XSD/ClaroBonosMultiLineasRuleSet.xsd" ::)

declare namespace par = "http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";

declare variable $outXml as element() (:: schema-element(clar:ClaroBonosMultiLineasRuleSetResponse) ::) external;

declare function local:func($outXml as element() (:: schema-element(clar:ClaroBonosMultiLineasRuleSetResponse) ::)) as element() (:: schema-element(clar:ClaroBonosMultiLineasRuleSetResponse) ::) {
    <clar:ClaroBonosMultiLineasRuleSetResponse>
        <clar:DecisionID>{fn:data($outXml/clar:DecisionID)}</clar:DecisionID>
        <par:SolicitudSalida>
            <SolicitudSalida>
                {
                    for $bonosLineas in $outXml/par:SolicitudSalida/SolicitudSalida/bonosLineas
                    return 
                    <bonosLineas>
                        <aplicaFullClaro>{fn:data($bonosLineas/aplicaFullClaro)}</aplicaFullClaro>
                        {
                            for $filtrosAplicados in $bonosLineas/filtrosAplicados
                            return 
                            <filtrosAplicados>{fn:data($filtrosAplicados)}</filtrosAplicados>
                        }
                        <idSga>{fn:data($bonosLineas/idSga)}</idSga>
                        <lineaCombo>{fn:data($bonosLineas/lineaCombo)}</lineaCombo>
                        {
                            for $listaBundles in $bonosLineas/listaBundles
                            return 
                            <listaBundles>
                                <accionEjecutar>{fn:data($listaBundles/accionEjecutar)}</accionEjecutar>
                                <bonoDesc>{fn:data($listaBundles/bonoDesc)}</bonoDesc>
                                <bonoID>{fn:data($listaBundles/bonoID)}</bonoID>
                                <categoriaBono>{fn:data($listaBundles/categoriaBono)}</categoriaBono>
                                <codExclusion>{fn:data($listaBundles/codExclusion)}</codExclusion>
                                <descTipoBonoRetencion>{fn:data($listaBundles/descTipoBonoRetencion)}</descTipoBonoRetencion>
                                <descuento>{fn:data($listaBundles/descuento)}</descuento>
                                <estadoBono>{fn:data($listaBundles/estadoBono)}</estadoBono>
                                <estadoProgramacion>{fn:data($listaBundles/estadoProgramacion)}</estadoProgramacion>
                                <fechaFin>{fn:data($listaBundles/fechaFin)}</fechaFin>
                                <fechaInicio>{fn:data($listaBundles/fechaInicio)}</fechaInicio>
                                <fechaNuevaFin>{fn:data($listaBundles/fechaNuevaFin)}</fechaNuevaFin>
                                <grupoBono>{fn:data($listaBundles/grupoBono)}</grupoBono>
                                <id>{fn:data($listaBundles/id)}</id>
                                <idSga>{fn:data($listaBundles/idSga)}</idSga>
                                <name>{fn:data($listaBundles/name)}</name>
                                <observacion>{fn:data($listaBundles/observacion)}</observacion>
                                <PO>{fn:data($listaBundles/PO)}</PO>
                                <POServAdicional>{fn:data($listaBundles/POServAdicional)}</POServAdicional>
                                <periodo>{fn:data($listaBundles/periodo)}</periodo>
                                <plataforma>{fn:data($listaBundles/plataforma)}</plataforma>
                                <prioridad>{fn:data($listaBundles/prioridad)}</prioridad>
                                <tipoDescuento>{fn:data($listaBundles/tipoDescuento)}</tipoDescuento>
                                <velocidad>{fn:data($listaBundles/velocidad)}</velocidad>
                            </listaBundles>
                        }
                        <msisdn>{fn:data($bonosLineas/msisdn)}</msisdn>
                        <POVelocidadBase>{fn:data($bonosLineas/POVelocidadBase)}</POVelocidadBase>
                        <tipoTecnologia>{fn:data($bonosLineas/tipoTecnologia)}</tipoTecnologia>
                        <velocidad>{fn:data($bonosLineas/velocidad)}</velocidad>
                        <velocidadSga>{fn:data($bonosLineas/velocidadSga)}</velocidadSga>
                    </bonosLineas>
                }
                <contadorFija>{fn:data($outXml/par:SolicitudSalida/SolicitudSalida/contadorFija)}</contadorFija>
                <contadorMovil>{fn:data($outXml/par:SolicitudSalida/SolicitudSalida/contadorMovil)}</contadorMovil>
                <etiquetaDeEvalFullClaro>{fn:data($outXml/par:SolicitudSalida/SolicitudSalida/etiquetaDeEvalFullClaro)}</etiquetaDeEvalFullClaro>
                {
                    for $listaError in $outXml/par:SolicitudSalida/SolicitudSalida/listaError
                    return 
                    <listaError>{fn:data($listaError)}</listaError>
                }
                <statusTransaccion>{fn:data($outXml/par:SolicitudSalida/SolicitudSalida/statusTransaccion)}</statusTransaccion>
            </SolicitudSalida>
        </par:SolicitudSalida>
    </clar:ClaroBonosMultiLineasRuleSetResponse>
};

local:func($outXml)
