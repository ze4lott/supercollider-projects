import json
import random

data = {
    "moon_phase": random.random(),
    "solar_activity": random.random(),
    "solar_wind": random.randint(250, 800),
}

if data["solar_activity"] < 0.25:
    data["mode"] = "dormant"
elif data["solar_activity"] < 0.50:
    data["mode"] = "active"
elif data["solar_activity"] < 0.75:
    data["mode"] = "storm"
else:
    data["mode"] = "chaotic"

with open("../data/space.json", "w") as f:
    json.dump(data, f, indent=4)

print(data)
