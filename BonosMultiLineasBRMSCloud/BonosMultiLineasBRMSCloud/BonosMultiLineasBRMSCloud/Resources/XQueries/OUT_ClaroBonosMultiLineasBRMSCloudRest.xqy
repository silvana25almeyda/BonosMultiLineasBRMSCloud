xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace par="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";
(:: import schema at "../XSD/ClaroBonosMultiLineasRuleSetRest.xsd" ::)

declare variable $outXml as element() (:: schema-element(par:Response) ::) external;

declare function local:func($outXml as element() (:: schema-element(par:Response) ::)) as element() (:: schema-element(par:Response) ::) {
    <par:Response>
        <par:DecisionID>{fn:data($outXml/par:DecisionID)}</par:DecisionID>
        <par:SolicitudSalida>
            {
                for $bonosLineas in $outXml/par:SolicitudSalida/bonosLineas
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
                            {
                                if ($listaBundles/accionEjecutar)
                                then <accionEjecutar>{fn:data($listaBundles/accionEjecutar)}</accionEjecutar>
                                else ()
                            }
                            {
                                if ($listaBundles/bonoDesc)
                                then <bonoDesc>{fn:data($listaBundles/bonoDesc)}</bonoDesc>
                                else ()
                            }
                            <bonoID>{fn:data($listaBundles/bonoID)}</bonoID>
                            {
                                if ($listaBundles/categoriaBono)
                                then <categoriaBono>{fn:data($listaBundles/categoriaBono)}</categoriaBono>
                                else ()
                            }
                            {
                                if ($listaBundles/codExclusion)
                                then <codExclusion>{fn:data($listaBundles/codExclusion)}</codExclusion>
                                else ()
                            }
                            {
                                if ($listaBundles/descTipoBonoRetencion)
                                then <descTipoBonoRetencion>{fn:data($listaBundles/descTipoBonoRetencion)}</descTipoBonoRetencion>
                                else ()
                            }
                            {
                                if ($listaBundles/descuento)
                                then <descuento>{fn:data($listaBundles/descuento)}</descuento>
                                else ()
                            }
                            {
                                if ($listaBundles/estadoBono)
                                then <estadoBono>{fn:data($listaBundles/estadoBono)}</estadoBono>
                                else ()
                            }
                            {
                                if ($listaBundles/estadoProgramacion)
                                then <estadoProgramacion>{fn:data($listaBundles/estadoProgramacion)}</estadoProgramacion>
                                else ()
                            }
                            {
                                if ($listaBundles/fechaFin)
                                then <fechaFin>{fn:data($listaBundles/fechaFin)}</fechaFin>
                                else ()
                            }
                            {
                                if ($listaBundles/fechaInicio)
                                then <fechaInicio>{fn:data($listaBundles/fechaInicio)}</fechaInicio>
                                else ()
                            }
                            {
                                if ($listaBundles/fechaNuevaFin)
                                then <fechaNuevaFin>{fn:data($listaBundles/fechaNuevaFin)}</fechaNuevaFin>
                                else ()
                            }
                            {
                                if ($listaBundles/grupoBono)
                                then <grupoBono>{fn:data($listaBundles/grupoBono)}</grupoBono>
                                else ()
                            }
                            {
                                if ($listaBundles/id)
                                then <id>{fn:data($listaBundles/id)}</id>
                                else ()
                            }
                            {
                                if ($listaBundles/idSga)
                                then <idSga>{fn:data($listaBundles/idSga)}</idSga>
                                else ()
                            }
                            {
                                if ($listaBundles/name)
                                then <name>{fn:data($listaBundles/name)}</name>
                                else ()
                            }
                            {
                                if ($listaBundles/observacion)
                                then <observacion>{fn:data($listaBundles/observacion)}</observacion>
                                else ()
                            }
                            {
                                if ($listaBundles/PO)
                                then <PO>{fn:data($listaBundles/PO)}</PO>
                                else ()
                            }
                            {
                                if ($listaBundles/POServAdicional)
                                then <POServAdicional>{fn:data($listaBundles/POServAdicional)}</POServAdicional>
                                else ()
                            }
                            <periodo>{fn:data($listaBundles/periodo)}</periodo>
                            {
                                if ($listaBundles/plataforma)
                                then <plataforma>{fn:data($listaBundles/plataforma)}</plataforma>
                                else ()
                            }
                            <prioridad>{fn:data($listaBundles/prioridad)}</prioridad>
                            {
                                if ($listaBundles/tipoDescuento)
                                then <tipoDescuento>{fn:data($listaBundles/tipoDescuento)}</tipoDescuento>
                                else ()
                            }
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
            <contadorFija>{fn:data($outXml/par:SolicitudSalida/contadorFija)}</contadorFija>
            <contadorMovil>{fn:data($outXml/par:SolicitudSalida/contadorMovil)}</contadorMovil>
            <etiquetaDeEvalFullClaro>{fn:data($outXml/par:SolicitudSalida/etiquetaDeEvalFullClaro)}</etiquetaDeEvalFullClaro>
            {
                for $listaError in $outXml/par:SolicitudSalida/listaError
                return 
                <listaError>{fn:data($listaError)}</listaError>
            }
            <statusTransaccion>{fn:data($outXml/par:SolicitudSalida/statusTransaccion)}</statusTransaccion>
        </par:SolicitudSalida>
    </par:Response>
};

local:func($outXml)
