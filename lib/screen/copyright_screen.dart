import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';

class CopyrightScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingProvider>(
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
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(
                            Icons.keyboard_backspace,
                            color: AppColor.appGreyColor,
                          ),
                        ),
                        Text("Licencia de Copyright",
                            style: AppFont.getCircular20Style()),
                        Container(
                          width: 20,
                        )
                      ],
                    ),
                    height: 56.0),
                Expanded(
//                  padding: const EdgeInsets.only(top: 0.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      margin: EdgeInsets.only(top: 10),
                      padding: EdgeInsets.only(right: 10.0, left: 10, top: 10.0),
                      decoration: BoxDecoration(
                      color: AppColor.appBackgroundColor,
                      borderRadius: BorderRadius.all(Radius.circular(14))),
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
                                  getTextSpanForNormal(
                                      "Poseemos todos los derechos de nuestros servicios tales como Aplicaciones, Logos, Nombre, Iconos, Diseños y otro contenido. \n \n"),
                                  getTextSpanForNormal(
                                      "No venderá, alquilará, arrendará, prestará, redistribuirá, asignará, sublicenciará, volverá a publicar, otorgará una garantía real ni transferirá ningún derecho sobre los servicios, en su totalidad o en parte. \n \n"),
                                  getTextSpanForNormal(
                                      "No deberá eliminar ni modificar ningún aviso de derechos de autor y / u otros avisos de propiedad intelectual o marcas de agua de ningún Contenido. Nada en estos términos le otorga una licencia para usar las marcas comerciales de o las marcas comerciales de terceros en los servicios sin nuestro consentimiento. \n \n"),
                                  getTextSpanForNormal(
                                      "Le otorgamos una licencia limitada, personal, intransferible, no sublicenciable, mundial y no exclusiva para usar nuestros servicios solo para uso no comercial y únicamente de acuerdo con estos términos y las reglas o políticas aplicadas por cualquier proveedor de tienda de aplicaciones o operador desde cuyo sitio descargó una aplicación. La concesión y la continuación de la licencia anterior están condicionadas a su cumplimiento de estos términos, nuestra Política de privacidad y las reglas o políticas aplicadas por cualquier proveedor de la tienda de aplicaciones desde el que descargó una Aplicación. No podrá (y no permitirá que ningún tercero), excepto en la medida expresamente permitida por la ley aplicable, copie, modifique, enmarque, cree un trabajo derivado, realice ingeniería inversa, realice un ensamblaje inverso o intente descubrir cualquier código fuente en los servicios.\n \n"),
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
    );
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
