xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace clar="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet";
(:: import schema at "../XSD/ClaroBonosMultiLineasRuleSet.xsd" ::)

declare namespace par = "http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";

declare variable $mensajeRespuesta as xs:string external;

declare function local:func($mensajeRespuesta as xs:string) as element() (:: schema-element(clar:ClaroBonosMultiLineasRuleSetResponse) ::) {
    <clar:ClaroBonosMultiLineasRuleSetResponse>
        <clar:DecisionID></clar:DecisionID>
        <par:SolicitudSalida>
            <SolicitudSalida>
                <contadorFija></contadorFija>
                <contadorMovil></contadorMovil>
                <etiquetaDeEvalFullClaro></etiquetaDeEvalFullClaro>
                <listaError></listaError>
                <statusTransaccion>{fn:data($mensajeRespuesta)}</statusTransaccion>
            </SolicitudSalida>
        </par:SolicitudSalida>
    </clar:ClaroBonosMultiLineasRuleSetResponse>
};

local:func($mensajeRespuesta)