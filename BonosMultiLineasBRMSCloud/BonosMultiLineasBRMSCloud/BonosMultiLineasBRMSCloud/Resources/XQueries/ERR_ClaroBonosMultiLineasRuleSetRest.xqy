xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace par="http://www.ibm.com/rules/decisionservice/ClaroBonosMultiLineasRuleApp/ClaroBonosMultiLineasRuleSet/param";
(:: import schema at "../XSD/ClaroBonosMultiLineasRuleSetRest.xsd" ::)

declare variable $mensajeRespuesta as xs:string external;

declare function local:func($mensajeRespuesta as xs:string) as element() (:: schema-element(par:Response) ::) {
    <par:Response>
        <par:DecisionID></par:DecisionID>
        <par:SolicitudSalida>
            <contadorFija></contadorFija>
            <contadorMovil></contadorMovil>
            <etiquetaDeEvalFullClaro></etiquetaDeEvalFullClaro>
            <listaError></listaError>
            <statusTransaccion>{fn:data($mensajeRespuesta)}</statusTransaccion>
        </par:SolicitudSalida>
    </par:Response>
};

local:func($mensajeRespuesta)
