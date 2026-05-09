//import 'dart:ffi';

import 'package:examen_0488_alumn/view/botonCuston.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/main_viewmodel.dart';
import '../view/side_menu.dart';
import '../model/coffe_model.dart'; // Asegúrate de importar el archivo donde esté tu enum CoffeeKey

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  final String nomAlumne = "Ivan Garcia ";

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MainViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text("Examen 0488 - $nomAlumne")),
      body: Row(
        children: [
          SafeArea(child: SideMenu()),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(
                      vm.estatGeneralApp.missatgePantalla,
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Row(
                      children: [
                        BotoCustom(
                          text: "modeEco",
                          alFerClic: () {
                            vm.clickCurtModeEco();
                          },
                          alFerClicLlarg: () {
                            vm.clickLlargModeEco(); // Corregido: antes llamaba a clickCurtModeEco aquí dentro
                          },
                          colorFons: vm.estatGeneralApp.color4,
                          colorText: vm.estatGeneralApp.color5,
                        ),
                        BotoCustom(
                          text: "Neteja",
                          alFerClic: () {
                            // Usamos la nueva lógica genérica pasando el Enum
                            vm.clickCurt(CoffeeKey.neteja);
                          },
                          alFerClicLlarg: () {
                            vm.clickLargo(CoffeeKey.neteja);
                          },
                          colorFons: Colors.blue,
                          colorText: Colors.white,
                        ),
                        BotoCustom(
                          text: "Expresso",
                          alFerClic: () {
                            vm.clickCurt(CoffeeKey.cafeCurt);
                          },
                          alFerClicLlarg: () {
                            vm.clickLargo(CoffeeKey.cafeCurt);
                          },
                        ),
                        BotoCustom(
                          text: "Americano",
                          alFerClic: () {
                            vm.clickCurt(CoffeeKey.cafeLlarg);
                          },
                          alFerClicLlarg: () {
                            vm.clickLargo(CoffeeKey.cafeLlarg);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ); // Scaffold
  } // End override build
} // End main Screen
