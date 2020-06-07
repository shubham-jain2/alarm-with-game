import 'dart:convert';

import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';


class PrivacyPolicyScreen extends StatefulWidget{
  @override
  _PrivacyPolicyScreenState createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {

  WebViewController _controller;
  @override
  Widget build(BuildContext context) {

    return Consumer<SettingProvider>(
      builder: (BuildContext context, SettingProvider model, Widget child) {
        return Container(
          decoration: BoxDecoration(gradient: getLinerGradient(model),
          color: Colors.black

          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
              appBar:  AppBar(
              title: Text("Privacy Policy", style: AppFont.getCircular20Style()),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0.0,
              iconTheme: IconThemeData(
                  color: AppColor.appGreyColor
              ),
            ),
            body: Center(
              child: Container(
                clipBehavior: Clip.hardEdge,
                  padding: EdgeInsets.all(14.0),
                  width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                    color: AppColor.appBackgroundColor,
                  borderRadius: BorderRadius.all(Radius.circular(14))
                ),
                  child: WebviewScaffold(
                      url:  Uri.dataFromString("""
                     <!DOCTYPE html>
<html>
<body style="background-color:#F5F7FA;">
<p class="c3"><strong><span class="c4">POL&Iacute;TICA DE PRIVACIDAD - A&amp;L Software</span></strong></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><span class="c1">Fecha: 02/06/2020</span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><strong><span class="c4">Introducci&oacute;n</span></strong></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3">El presente documento de Pol&iacute;tica de Privacidad establece los t&eacute;rminos en que A&amp;L Software usa y protege la informaci&oacute;n que es proporcionada por sus usuarios al momento de utilizar su aplicaci&oacute;n <span class="c9">Behend</span>. Esta empresa usar&aacute; m&eacute;todos razonables para mantener la seguridad de los datos de sus usuarios, Sin embargo, ning&uacute;n sistema de seguridad es impenetrable, debido a esto, no le podemos garantizar la seguridad total de sus datos, aun asi<span class="c1">&nbsp;lo aseguramos que los datos solo se emplear&aacute;n de acuerdo con los t&eacute;rminos de este documento en lo que concierne a A&amp;L Software, sin embargo esta Pol&iacute;tica de Privacidad puede cambiar con el tiempo o ser actualizada por lo que le recomendamos y enfatizamos revisar continuamente esta p&aacute;gina para asegurarse que est&aacute; de acuerdo con dichos cambios.</span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><strong><span class="c4">Como Contactarnos</span></strong></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3">Si tiene alguna pregunta sobre la pol&iacute;tica de privacidad o quiere contactarnos por favor escribanos en <span class="c0"><a class="c7" href="mailto:AYLsoftwareCompany@gmail.com">AYLsoftwareCompany@gmail.com</a></span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><strong><span class="c4">Informaci&oacute;n que recolectamos</span></strong></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><span class="c1">La informaci&oacute;n que es recogida por nuestra aplicaci&oacute;n podr&aacute; recoger informaci&oacute;n personal como la siguiente: informaci&oacute;n demogr&aacute;fica&hellip; Nuestro sitio web emplea la informaci&oacute;n con el fin de proporcionar el mejor servicio posible, y mejorar nuestros productos y servicios. </span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c2"><strong><span class="c4">Informaci&oacute;n de Registro</span></strong></p>
<p class="c2">No se requiere que usted nos d&eacute; a nosotros ning&uacute;n tipo de informaci&oacute;n personal para acceder a nuestra app ni para ver la informaci&oacute;n que proveemos generalmente en nuestra app. Sin embargo, podremos ofrecerle la oportunidad de unirse a nuestra lista de correo. A pesar de que no es necesario registrarse para acceder a nuestra app, puede que tambi&eacute;n se le pida que nos provea informaci&oacute;n adicional, como su edad, g&eacute;nero, y otra informaci&oacute;n personal para que usted reciba informaci&oacute;n adicional de nuestros servicios a futuro.</p>
<p class="c3"><span class="c4">Servicios de localizaci&oacute;n</span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><span class="c1">Para prestar servicios de localizaci&oacute;n A&amp;L Software podr&aacute; reunir, utilizar y compartir datos exactos sobre ubicaciones, incluyendo la situaci&oacute;n geogr&aacute;fica en tiempo real de su ordenador o de su dispositivo. Salvo que nos den su consentimiento, estos datos de localizaci&oacute;n se recogen de manera an&oacute;nima de forma que no pueden utilizarse para identificarlo personalmente, y son usados para suministrar y mejorar sus productos y servicios de localizaci&oacute;n. </span></p>
<h3 id="h.fgju7zcwdpio" class="c3 c6">&nbsp;</h3>
<p class="c3"><strong><span class="c4">Lo que hacemos con su informaci&oacute;n</span></strong></p>
<p class="c2"><span class="c1">En general, A&amp;L Software podr&aacute; usar informaci&oacute;n sobre usted para proporcionar y mejorar El Servicio. A&amp;L Software podr&aacute; compartir esta informaci&oacute;n con otras entidades de forma no-personal para estudios demogr&aacute;ficos e informaci&oacute;n preferencial para los usuarios del servicio o para otros prop&oacute;sitos. Esta informaci&oacute;n podr&aacute; incluir el uso y la data demogr&aacute;fica, pero no incluir&aacute; informaci&oacute;n personal (tal como su direcci&oacute;n de correo electr&oacute;nico).</span></p>
<p class="c2">Si usted provee a A&amp;L Software&nbsp;con informaci&oacute;n personal, tomaremos razonados y apropiados pasos para proteger esta informaci&oacute;n. Excepto conforme est&aacute; descrito en esta Pol&iacute;tica de Privacidad, A&amp;L Software<span class="c1">&nbsp;no revelar&aacute;, compartir&aacute;, vender&aacute; ni rentar&aacute; informaci&oacute;n personal recolectada en nuestra Website a terceros para su uso promocional sin su consentimiento a menos que un juez as&iacute; lo requiera. </span></p>
<p class="c2">Para mantenerlo informado sobre nuestros servicios, podr&iacute;amos enviar correos electr&oacute;nicos y anuncios que son necesarios para la administraci&oacute;n de nuestra app. Tambi&eacute;n podr&iacute;amos proveer a nuestros usuarios con la opci&oacute;n de unirse a nuestra lista de correos electr&oacute;nicos para recibir informaci&oacute;n adicional sobre nuestra app, servicios, ofertas y regalos.</p>
<h3 id="h.kspeydnmsw5a" class="c3 c6">&nbsp;</h3>
<p class="c3"><strong><span class="c4">Seguridad</span></strong></p>
<p class="c2"><span class="c1">Usamos m&eacute;todos razonables de seguridad para proteger su informaci&oacute;n. Sin embargo, ning&uacute;n sistema de seguridad es impenetrable, debido a esto, no le podemos garantizar la seguridad total de sus datos. Es tambi&eacute;n posible que la informaci&oacute;n que usted nos provea pueda ser interceptada durante la transmisi&oacute;n de datos.</span></p>
<p class="c2">La Pol&iacute;tica de Privacidad de <span class="c9">Behend</span><span class="c1">&nbsp;no se extiende a nada inherente en la operaci&oacute;n de otras apps o sitios web, por lo tanto m&aacute;s lejos del control de A&amp;L Software no se aplicar&aacute; de ninguna manera contraria a la ley o los reglamentos del gobierno.</span></p>
<p class="c2"><strong><span class="c4">Ni&ntilde;os</span></strong></p>
<p class="c2"><span class="c1">En cumplimiento del Acta Federal de 1998 para la Privacidad On-line y la Protecci&oacute;n de Ni&ntilde;os (COPPA), no pediremos conscientemente informaci&oacute;n personal de ninguna persona menor a trece (13) a&ntilde;os sin el consentimiento de sus padres. Cualquier persona que nos proporciona este tipo de informaci&oacute;n representa que tiene 13 o m&aacute;s a&ntilde;os de edad.</span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3 c5">&nbsp;</p>
<p class="c3"><span class="c4">Control de su informaci&oacute;n personal</span></p>
<p class="c3 c5">&nbsp;</p>
<p class="c3">En cualquier momento usted puede restringir la recopilaci&oacute;n o el uso de la informaci&oacute;n personal que es proporcionada a A&amp;L Software Cada vez que se le solicite rellenar un formulario, como el de alta de usuario, puede marcar o desmarcar la opci&oacute;n de recibir informaci&oacute;n por correo electr&oacute;nico. En caso de que haya marcado la opci&oacute;n de recibir nuestro bolet&iacute;n o publicidad usted puede cancelarla en cualquier momento. Esta empresa no vender&aacute;, ceder&aacute; ni distribuir&aacute; la informaci&oacute;n personal que es recopilada sin su consentimiento, salvo que sea requerido por un juez con una orden judicial. A&amp;L Software Se reserva el derecho de cambiar los t&eacute;rminos de la presente Pol&iacute;tica de Privacidad en cualquier momento.</p>

</body>
</html>

                      
                      """, mimeType: 'text/html').toString()
                  ),)
            ),
          ),
        );
      },
    );
  }

  Future<String> getFileData() async {
    final text =  await rootBundle.loadString("assets/files/PoliticadeprivacidadPrivacyPolicyALSoftware.html");
    _controller.loadUrl( Uri.dataFromString(
        text,
        mimeType: 'text/html',
        encoding: Encoding.getByName('utf-8')
    ).toString());
  }



}