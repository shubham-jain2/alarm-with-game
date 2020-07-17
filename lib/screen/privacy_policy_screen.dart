import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  @override
  _PrivacyPolicyScreenState createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Consumer<SettingProvider>(
        builder: (BuildContext context, SettingProvider model, Widget child) {
          return Container(
            decoration: BoxDecoration(
                gradient: getLinerGradient(model), color: Colors.black),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Column(
                children: <Widget>[
                  getAppBarWidget(
                      context,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: Icon(
                              Icons.keyboard_backspace,
                              color: AppColor.appGreyColor,
                            ),
                          ),
                          Text("Política de privacidad",
                              style: AppFont.getCircular20Style()),
                          Container(
                            width: 20,
                          )
                        ],
                      ),
                      height: 56.0),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        margin: EdgeInsets.only(top: 10),
                        padding:
                            EdgeInsets.only(right: 10.0, left: 10, top: 10.0),
                        decoration: BoxDecoration(
                          color: AppColor.appBackgroundColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(14),
                          ),
                        ),
                        child: getFadingEdgeParent(
                            SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  RichText(
                                    text: TextSpan(
                                      text: '\n',
                                      style: AppFont.getRoboto14Style(),
                                      children: <TextSpan>[
                                        getTextSpanForBold(
                                            "POLÍTICA DE PRIVACIDAD - A&L Software \n \n"),
                                        getTextSpanForNormal(
                                            "Fecha: 02/06/2020 \n \n"),
                                        getTextSpanForBold(
                                            "Introducción \n \n"),
                                        getTextSpanForNormal(
                                            "El presente documento de Política de Privacidad establece los términos en que A&L Software usa y protege la información que es proporcionada por sus usuarios al momento de utilizar su aplicación"),
                                        getTextSpanForBold(" Behend. "),
                                        getTextSpanForNormal(
                                            "Esta empresa usará métodos razonables para mantener la seguridad de los datos de sus usuarios, Sin embargo, ningún sistema de seguridad es impenetrable, debido a esto, no le podemos garantizar la seguridad total de sus datos, aun asi lo aseguramos que los datos solo se emplearán de acuerdo con los términos de este documento en lo que concierne a A&L Software, sin embargo esta Política de Privacidad puede cambiar con el tiempo o ser actualizada por lo que le recomendamos y enfatizamos revisar continuamente esta página para asegurarse que está de acuerdo con dichos cambios. \n\n"),
                                        getTextSpanForBold(
                                            "Como Contactarnos \n\n"),
                                        getTextSpanForNormal(
                                            "Si tiene alguna pregunta sobre la política de privacidad o quiere contactarnos por favor escribanos en")
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: openMail,
                                    child: Text(
                                      "AYLsoftwareCompany@gmail.com",
                                      style: TextStyle(
                                          decoration: TextDecoration.underline),
                                    ),
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      text: '\n',
                                      style: AppFont.getRoboto14Style(),
                                      children: <TextSpan>[
                                        getTextSpanForBold(
                                            "Información que recolectamos \n \n"),
                                        getTextSpanForNormal(
                                            "La información que es recogida por nuestra aplicación podrá recoger información personal como la siguiente: información demográfica… Nuestro sitio web emplea la información con el fin de proporcionar el mejor servicio posible, y mejorar nuestros productos y servicios. \n \n"),
                                        getTextSpanForBold(
                                            "Información de Registro \n \n"),
                                        getTextSpanForNormal(
                                            "No se requiere que usted nos dé a nosotros ningún tipo de información personal para acceder a nuestra app ni para ver la información que proveemos generalmente en nuestra app. Sin embargo, podremos ofrecerle la oportunidad de unirse a nuestra lista de correo. A pesar de que no es necesario registrarse para acceder a nuestra app, puede que también se le pida que nos provea información adicional, como su edad, género, y otra información personal para que usted reciba información adicional de nuestros servicios a futuro. \n\n"),
                                        getTextSpanForBold(
                                            "Servicios de localización \n\n "),
                                        getTextSpanForNormal(
                                            "Para prestar servicios de localización A&L Software podrá reunir, utilizar y compartir datos exactos sobre ubicaciones, incluyendo la situación geográfica en tiempo real de su ordenador o de su dispositivo. Salvo que nos den su consentimiento, estos datos de localización se recogen de manera anónima de forma que no pueden utilizarse para identificarlo personalmente, y son usados para suministrar y mejorar sus productos y servicios de localización.. \n\n\n\n"),
                                        getTextSpanForBold(
                                            "Lo que hacemos con su información \n\n"),
                                        getTextSpanForNormal(
                                            "En general, A&L Software podrá usar información sobre usted para proporcionar y mejorar El Servicio. A&L Software podrá compartir esta información con otras entidades de forma no-personal para estudios demográficos e información preferencial para los usuarios del servicio o para otros propósitos. Esta información podrá incluir el uso y la data demográfica, pero no incluirá información personal (tal como su dirección de correo electrónico). \n\n Si usted provee a A&L Software con información personal, tomaremos razonados y apropiados pasos para proteger esta información. Excepto conforme está descrito en esta Política de Privacidad, A&L Software no revelará, compartirá, venderá ni rentará información personal recolectada en nuestra Website a terceros para su uso promocional sin su consentimiento a menos que un juez así lo requiera. \n\n Para mantenerlo informado sobre nuestros servicios, podríamos enviar correos electrónicos y anuncios que son necesarios para la administración de nuestra app. También podríamos proveer a nuestros usuarios con la opción de unirse a nuestra lista de correos electrónicos para recibir información adicional sobre nuestra app, servicios, ofertas y regalos. \n\n"),
                                        getTextSpanForBold("Seguridad\n\n"),
                                        getTextSpanForNormal(
                                            """Usamos métodos razonables de seguridad para proteger su información. Sin embargo, ningún sistema de seguridad es impenetrable, debido a esto, no le podemos garantizar la seguridad total de sus datos. Es también posible que la información que usted nos provea pueda ser interceptada durante la transmisión de datos.

La Política de Privacidad de"""),
                                        getTextSpanForBold(" Behend "),
                                        getTextSpanForNormal(
                                            "no se extiende a nada inherente en la operación de otras apps o sitios web, por lo tanto más lejos del control de A&L Software no se aplicará de ninguna manera contraria a la ley o los reglamentos del gobierno. \n\n"),
                                        getTextSpanForBold("Niños \n\n"),
                                        getTextSpanForNormal(
                                            """En cumplimiento del Acta Federal de 1998 para la Privacidad On-line y la Protección de Niños (COPPA), no pediremos conscientemente información personal de ninguna persona menor a trece (13) años sin el consentimiento de sus padres. Cualquier persona que nos proporciona este tipo de información representa que tiene 13 o más años de edad.
\n\n"""),
                                        getTextSpanForBold(
                                            "Control de su información personal \n\n"),
                                        getTextSpanForNormal(
                                            "En cualquier momento usted puede restringir la recopilación o el uso de la información personal que es proporcionada a A&L Software Cada vez que se le solicite rellenar un formulario, como el de alta de usuario, puede marcar o desmarcar la opción de recibir información por correo electrónico. En caso de que haya marcado la opción de recibir nuestro boletín o publicidad usted puede cancelarla en cualquier momento. Esta empresa no venderá, cederá ni distribuirá la información personal que es recopilada sin su consentimiento, salvo que sea requerido por un juez con una orden judicial. A&L Software Se reserva el derecho de cambiar los términos de la presente Política de Privacidad en cualquier momento.")
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void openMail() {
    final url = "mailto: mailto:AYLsoftwareCompany@gmail.com";
    canLaunch(url).then((value) {
      if (value != null) {
        launch(url).then((value) => null);
      }
    });
  }

  TextSpan getTextSpanForNormal(String text) {
    return TextSpan(
        text: text,
        style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18.0));
  }

  TextSpan getTextSpanForBold(String text) {
    return TextSpan(
        text: text, style: AppFont.getCircular18Style(isBold: true));
  }
}
