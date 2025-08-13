-- PlanetData.lua
return {
    Mercury = {
        gravity = 0.38,
        atmosphere = "none",
        hazards = {"Solar Flare", "Vacuum Zone"},
        color = Color3.fromRGB(170, 150, 130),
        temperatureRange = {-173, 427},
        description = "The smallest planet, with extreme heat and cold."
    },
    Venus = {
        gravity = 0.91,
        atmosphere = "thick_toxic",
        hazards = {"Acid Rain", "Lava Flow", "Toxic Gas"},
        color = Color3.fromRGB(255, 200, 100),
        temperatureRange = {462, 462},
        description = "Hottest planet, covered in volcanoes and acid clouds."
    },
    Earth = {
        gravity = 1.0,
        atmosphere = "breathable",
        hazards = {"Rain", "Wind Gust"},
        color = Color3.fromRGB(80, 150, 200),
        temperatureRange = {-88, 58},
        description = "Our home planet, rich in life and water."
    },
    Mars = {
        gravity = 0.38,
        atmosphere = "thin",
        hazards = {"Dust Storm", "Sand Pit"},
        color = Color3.fromRGB(200, 100, 50),
        temperatureRange = {-125, 20},
        description = "The Red Planet, with giant canyons and dust storms."
    },
    Jupiter = {
        gravity = 2.5,
        atmosphere = "gas_giant",
        hazards = {"Lightning Strike", "Wind Vortex"},
        color = Color3.fromRGB(240, 180, 100),
        temperatureRange = {-145, -145},
        description = "Largest planet, with a giant storm called the Great Red Spot."
    },
    Saturn = {
        gravity = 1.07,
        atmosphere = "gas_giant",
        hazards = {"Ring Debris", "Magnetic Pull"},
        color = Color3.fromRGB(220, 200, 150),
        temperatureRange = {-178, -178},
        description = "Famous for its beautiful icy rings."
    },
    Uranus = {
        gravity = 0.89,
        atmosphere = "icy",
        hazards = {"Ice Slide", "Dark Zone"},
        color = Color3.fromRGB(150, 200, 200),
        temperatureRange = {-224, -224},
        description = "Tilted on its side, made of ice and gas."
    },
    Neptune = {
        gravity = 1.14,
        atmosphere = "icy_stormy",
        hazards = {"Supersonic Wind", "Frozen Trap"},
        color = Color3.fromRGB(80, 100, 255),
        temperatureRange = {-214, -214},
        description = "Windiest planet, with deep blue oceans of ice."
    }
}