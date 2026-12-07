window.catalogNavigationMenus = [
  {
    id: "cases",
    label: { en: "Phone Cases", pt: "Capas" },
    groups: [
      {
        label: { en: "iPhone", pt: "iPhone" },
        items: ["18", "17", "16", "15", "14", "13", "12", "11", "X"].map((version) => ({
          label: { en: "iPhone " + version, pt: "iPhone " + version },
          category: "cases",
          model: "iPhone " + version
        })).concat([{ label: { en: "iPhone · other models", pt: "iPhone · outros modelos" }, category: "cases", model: "iPhone" }])
      },
      {
        label: { en: "Samsung", pt: "Samsung" },
        items: ["S26", "S25", "S24", "S23", "S22", "A55", "A54", "A53"].map((model) => ({
          label: { en: "Samsung " + model, pt: "Samsung " + model },
          category: "cases",
          model: "Samsung Galaxy " + model
        })).concat([{
          label: { en: "All others", pt: "Todos os outros" },
          category: "cases",
          brand: "Samsung",
          excludeModels: ["S26", "S25", "S24", "S23", "S22", "A55", "A54", "A53"]
            .map((model) => "Samsung Galaxy " + model)
        }])
      },
      {
        label: { en: "iPad", pt: "iPad" },
        items: ["Pro", "Mini", "Air", "Kids"].map((model) => ({
          label: { en: "iPad " + model, pt: "iPad " + model },
          category: "cases",
          model: "iPad " + model
        }))
      },
      {
        label: { en: "Laptop cases & other brands", pt: "Capas para computador e outras marcas" },
        items: [
          { label: { en: "Laptop Sleeves", pt: "Capas para portátil" }, category: "cases", type: "laptop" },
          { label: { en: "Laptop Bags", pt: "Malas para portátil" }, category: "cases", type: "laptop" },
          { label: { en: "Xiaomi cases", pt: "Capas Xiaomi" }, category: "cases", brand: "Xiaomi" },
          { label: { en: "Google cases", pt: "Capas Google" }, category: "cases", brand: "Google" },
          { label: { en: "Huawei cases", pt: "Capas Huawei" }, category: "cases", brand: "Huawei" }
        ]
      }
    ]
  },
  {
    id: "screen-protectors",
    label: { en: "Screen Protectors", pt: "Películas" },
    groups: [
      {
        label: { en: "iPhone", pt: "iPhone" },
        items: [{ label: { en: "iPhone Duo", pt: "iPhone Duo" }, category: "screen-protectors", model: "iPhone Duo" }]
          .concat(["18", "17", "16", "15", "14", "13", "12", "11"].map((version) => ({
            label: { en: "iPhone " + version, pt: "iPhone " + version },
            category: "screen-protectors",
            model: "iPhone " + version
          })))
          .concat([{ label: { en: "iPhone · other models", pt: "iPhone · outros modelos" }, category: "screen-protectors", model: "iPhone" }])
      },
      {
        label: { en: "Samsung", pt: "Samsung" },
        items: ["S26", "S25", "S24", "S23", "S22", "S21", "S20"].map((model) => ({
          label: { en: "Samsung " + model, pt: "Samsung " + model },
          category: "screen-protectors",
          model: "Samsung Galaxy " + model
        })).concat([{
          label: { en: "All others", pt: "Todos os outros" },
          category: "screen-protectors",
          brand: "Samsung",
          excludeModels: ["S26", "S25", "S24", "S23", "S22", "S21", "S20"]
            .map((model) => "Samsung Galaxy " + model)
        }])
      },
      {
        label: { en: "Forward Hydrogel Film Protector", pt: "Películas de hidrogel Forward" },
        items: [
          ["Forward Anti-Glare", "Forward antirreflexo", "anti-glare"],
          ["Forward Anti-Blue", "Forward anti-luz azul", "anti-blue"],
          ["Forward High Clear", "Forward alta transparência", "high clear"],
          ["Forward UV Diamond", "Forward UV Diamond", "uv diamond"],
          ["Forward Auto Repair Anti-Scratch", "Forward autorreparação antirriscos", "auto repair"],
          ["Forward Matte Privacy", "Forward mate de privacidade", "matte privacy"]
        ].map(([en, pt, type]) => ({ label: { en: en, pt: pt }, category: "screen-protectors", type: type }))
      },
      {
        label: { en: "Other brands & types", pt: "Outras marcas e tipos" },
        items: [
          { label: { en: "Google", pt: "Google" }, category: "screen-protectors", brand: "Google" },
          { label: { en: "Xiaomi", pt: "Xiaomi" }, category: "screen-protectors", brand: "Xiaomi" },
          { label: { en: "Huawei", pt: "Huawei" }, category: "screen-protectors", brand: "Huawei" },
          { label: { en: "Clear HD Full Curved", pt: "Clear HD Full Curved" }, category: "screen-protectors", type: "clear hd" },
          { label: { en: "Privacy Full Curved", pt: "Privacy Full Curved" }, category: "screen-protectors", type: "privacy" },
          { label: { en: "Camera Protector", pt: "Proteção para câmara" }, category: "screen-protectors", type: "camera" }
        ]
      }
    ]
  },
  {
    id: "cables-chargers",
    label: { en: "Cables & Chargers", pt: "Cabos & Carregadores" },
    groups: [
      {
        label: { en: "Charging cables", pt: "Cabos de carregamento" },
        items: [
          ["USB Type-C", "USB Type-C", "USB-C"],
          ["Micro USB", "Micro USB", "micro usb"],
          ["Magnetic Watch", "Relógio magnético", "watch"],
          ["Lightning", "Lightning", "lightning"],
          ["MagSafe", "MagSafe", "magsafe"]
        ].map(([en, pt, type]) => ({ label: { en: en, pt: pt }, category: "cables", type: type }))
      },
      {
        label: { en: "Cables", pt: "Cabos" },
        items: [
          ["Audio Cables", "Cabos de áudio", "audio"],
          ["Video Cables", "Cabos de vídeo", "video"],
          ["Ethernet Cables", "Cabos Ethernet", "ethernet"]
        ].map(([en, pt, type]) => ({ label: { en: en, pt: pt }, category: "cables", type: type }))
      },
      {
        label: { en: "Chargers", pt: "Carregadores" },
        items: [
          ["Wall Chargers", "Carregadores de parede", "charger"],
          ["Wall Chargers with Cables", "Carregadores de parede com cabos", "charger"],
          ["Fast Chargers", "Carregadores rápidos", "charger"],
          ["Wireless Chargers", "Carregadores sem fios", "wireless charger"],
          ["MagSafe Chargers", "Carregadores MagSafe", "magsafe"],
          ["3-in-1 Charging Stations", "Bases de carregamento 3 em 1", "charging station"],
          ["Laptop Chargers", "Carregadores para portátil", "laptop"],
          ["Car Chargers", "Carregadores de carro", "car charger"]
        ].map(([en, pt, type]) => ({ label: { en: en, pt: pt }, category: "chargers", type: type }))
          .concat([{ label: { en: "Powerbanks", pt: "Power banks" }, category: "power-banks" }])
      }
    ]
  },
  {
    id: "more-accessories",
    label: { en: "More accessories", pt: "Mais acessórios" },
    groups: [
      {
        label: { en: "Power", pt: "Energia" },
        items: [{ label: { en: "Powerbanks", pt: "Power banks" }, category: "power-banks" }]
      },
      {
        label: { en: "Audio", pt: "Áudio" },
        items: [
          { label: { en: "Earbuds", pt: "Auriculares" }, category: "earbuds" },
          { label: { en: "Speakers", pt: "Colunas" }, category: "earbuds", type: "speaker" }
        ]
      }
    ]
  }
];
