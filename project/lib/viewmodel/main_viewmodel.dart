import 'package:flutter/material.dart';
import '../model/general_app_state.dart'; // Per fitxers
import '../model/coffe_model.dart';

class MainViewModel extends ChangeNotifier {
  // 1. EL MODEL (Les dades de la app).
  GeneralAppState _estatGeneralApp;
  GeneralAppState get estatGeneralApp => _estatGeneralApp;

  // Per estàndards de desacoblament model-viewmodel
  // és millor que el constructor rebi les classes d'estats, no que les crei.
  // creem les instancies d'estat al main.
  MainViewModel(this._estatGeneralApp);
  // Mantenemos esta aparte porque su lógica es de colores, no de mensajes
  void clickCurtModoEco() {
    final Color colorTmp4 = _estatGeneralApp.color4;
    _estatGeneralApp = _estatGeneralApp.copyWith(
      modeEco:
          !_estatGeneralApp.modeEco, // Corregido: para que cambie de on/off
      color4: _estatGeneralApp.color5,
      color5: colorTmp4,
    );
    notifyListeners();
  }

  void clickLargoModoEco() {
    // no hace nada
  }
  // MÉTODO UNIFICADO: CLICK CORTO
  void clickCurt(CoffeeKey key) {
    String mensaje = "";

    if (key.isBeguda) {
      // Si es beguda, diferenciamos entre Curt (Expresso) y Llarg (Americano)
      mensaje = (key == CoffeeKey.cafeCurt)
          ? "Servimt Expresso normal"
          : "Servimt Americano normal";
    } else {
      // Si no es beguda, es Neteja (según tu Enum)
      mensaje = "Fent Neteja curta";
    }

    _estatGeneralApp = _estatGeneralApp.copyWith(missatgePantalla: mensaje);
    notifyListeners();
  }

  // MÉTODO UNIFICADO: CLICK LARGO
  void clickLargo(CoffeeKey key) {
    String mensaje = "";

    if (key.isBeguda) {
      mensaje = (key == CoffeeKey.cafeCurt)
          ? "ExpressoDoble"
          : "Americano Doble";
    } else {
      // Lógica especial de Neteja + Modo Eco
      mensaje = _estatGeneralApp.modeEco
          ? "ESTALVIA AGUA"
          : "fent neteja llarga";
    }

    _estatGeneralApp = _estatGeneralApp.copyWith(missatgePantalla: mensaje);
    notifyListeners();
  }
}
