xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns1="http://claro.com.pe/eai/ebs/operaciones/consultaclaves";
(:: import schema at "../../../../CON_SW_ConsultaClaves/CON_SW_ConsultaClaves/Resources/WSDL/ConsultaClaves.wsdl" ::)

declare variable $idTransaccion as xs:string external;
declare variable $ipAplicacion as xs:string external;
declare variable $usrAplicacion as xs:string external;
declare variable $codigoAplicacion as xs:string external;
declare variable $usuarioAplicacionEncriptado as xs:string external;
declare variable $claveEncriptado as xs:string external;

declare function local:func($idTransaccion as xs:string, 
                            $ipAplicacion as xs:string, 
                            $usrAplicacion as xs:string, 
                            $codigoAplicacion as xs:string, 
                            $usuarioAplicacionEncriptado as xs:string, 
                            $claveEncriptado as xs:string) 
                            as element() (:: schema-element(ns1:desencriptarRequest) ::) {
    <ns1:desencriptarRequest>
        <ns1:idTransaccion>{fn:data($idTransaccion)}</ns1:idTransaccion>
        <ns1:ipAplicacion>{fn:data($ipAplicacion)}</ns1:ipAplicacion>
        <ns1:ipTransicion></ns1:ipTransicion>
        <ns1:usrAplicacion>{fn:data($usrAplicacion)}</ns1:usrAplicacion>
        <ns1:idAplicacion></ns1:idAplicacion>
        <ns1:codigoAplicacion>{fn:data($codigoAplicacion)}</ns1:codigoAplicacion>
        <ns1:usuarioAplicacionEncriptado>{fn:data($usuarioAplicacionEncriptado)}</ns1:usuarioAplicacionEncriptado>
        <ns1:claveEncriptado>{fn:data($claveEncriptado)}</ns1:claveEncriptado>
    </ns1:desencriptarRequest>
};

local:func($idTransaccion, $ipAplicacion, $usrAplicacion, $codigoAplicacion, $usuarioAplicacionEncriptado, $claveEncriptado)