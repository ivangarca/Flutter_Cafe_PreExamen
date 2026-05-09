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
  MainViewModel(this._estatGeneralApp); //{}

  // FUNCIONS DE LA LÒGICA.
  void clickCurtModeEco() {
    final Color color5Tmp = _estatGeneralApp.color5;
    _estatGeneralApp = _estatGeneralApp.copyWith(
      modeEco: !_estatGeneralApp.modeEco,
      color5: _estatGeneralApp.color4,
      color4: color5Tmp,
    );
    notifyListeners();
  }

  void clickLlargModeEco() {
    // No fa res
  }

  void clickCurt(CoffeeKey key) {
    String mensaje = "";

    if (key.isBeguda) {
      // llama al boolean del model del enum
      if (key.label == "Expresso") {
        mensaje = "Servint Expresso normal";
      } else {
        mensaje = "Servint Americano normal";
      }
      //mensaje = (key == CoffeeKey.cafeCurt)
      //  ? "Servimt Expresso normal"
      // : "Servimt Americano normal";
    } else {
      // Si no es beguda, es Neteja (según tu Enum)
      mensaje = "Fent Neteja curta";
    }
    _estatGeneralApp = _estatGeneralApp.copyWith(missatgePantalla: mensaje);
    notifyListeners();
  }

  void clickLargo(CoffeeKey key) {
    String mensaje = "";

    if (key.isBeguda) {
      if (key.label == "Expresso") {
        mensaje = "Servint Expresso doble";
      } else {
        mensaje = "Servint Americano doble";
      }
    } else {
      if (_estatGeneralApp.modeEco) {
        mensaje = "ESTALVIA AGUA";
      } else {
        mensaje = "Fent neteja llarga";
      }
      // Lógica especial de Neteja + Modo Eco
      //mensaje = _estatGeneralApp.modeEco
          //? "ESTALVIA AGUA"
          //: "fent neteja llarga";
    }

    _estatGeneralApp = _estatGeneralApp.copyWith(missatgePantalla: mensaje);
    notifyListeners();
  }
}
