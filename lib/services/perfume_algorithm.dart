class PerfumeAlgorithm {
  static Map<String, int> generate(int p, int h, int s, int e) {
    Map<String, double> perfume = {
      "citron": 0,
      "menthe": 0,
      "lavande": 0,
      "rose": 0,
      "vanille": 0,
      "bois": 0,
    };

    // 🎭 PERSONNALITÉ
    switch (p) {
      case 1:
        perfume["rose"] = perfume["rose"]! + 3;
        perfume["vanille"] = perfume["vanille"]! + 2;
        break;
      case 2:
        perfume["citron"] = perfume["citron"]! + 3;
        perfume["menthe"] = perfume["menthe"]! + 2;
        break;
      case 3:
        perfume["lavande"] = perfume["lavande"]! + 3;
        perfume["bois"] = perfume["bois"]! + 2;
        break;
      case 4:
        perfume["bois"] = perfume["bois"]! + 3;
        perfume["vanille"] = perfume["vanille"]! + 2;
        break;
    }

    // 😊 HUMEUR
    switch (h) {
      case 1:
        perfume["citron"] = perfume["citron"]! + 2;
        perfume["rose"] = perfume["rose"]! + 1;
        break;
      case 2:
        perfume["lavande"] = perfume["lavande"]! + 3;
        break;
      case 3:
        perfume["menthe"] = perfume["menthe"]! + 2;
        perfume["lavande"] = perfume["lavande"]! + 1;
        break;
      case 4:
        perfume["rose"] = perfume["rose"]! + 3;
        perfume["vanille"] = perfume["vanille"]! + 2;
        break;
    }

    // 🧠 SOUVENIR
    switch (s) {
      case 1:
        perfume["vanille"] = perfume["vanille"]! + 3;
        break;
      case 2:
        perfume["bois"] = perfume["bois"]! + 2;
        perfume["lavande"] = perfume["lavande"]! + 1;
        break;
    }

    // 🎉 ÉVÉNEMENT
    switch (e) {
      case 1:
        perfume["lavande"] = perfume["lavande"]! + 2;
        break;
      case 2:
        perfume["vanille"] = perfume["vanille"]! + 2;
        perfume["rose"] = perfume["rose"]! + 1;
        break;
      case 3:
        perfume["menthe"] = perfume["menthe"]! + 3;
        break;
      case 4:
        perfume["rose"] = perfume["rose"]! + 3;
        break;
    }

    // =========================
    // 🔥 SAFE TOTAL (FIX ERROR)
    // =========================
    double total = perfume.values
        .fold(0.0, (double a, double b) => a + b);

    // ⚠️ éviter division par 0
    if (total == 0) {
      return {
        "citron": 0,
        "menthe": 0,
        "lavande": 0,
        "rose": 0,
        "vanille": 0,
        "bois": 0,
      };
    }

    // =========================
    // 💧 CONVERSION EN ML
    // =========================
    Map<String, int> result = {};

    perfume.forEach((key, value) {
      result[key] = ((value / total) * 5000).toInt();
    });

    return result;
  }
}