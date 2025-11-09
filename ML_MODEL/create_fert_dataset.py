import pandas as pd
import numpy as np

# Create a simple fertilizer dataset based on the notebook structure
np.random.seed(42)

soil_types = ['Loamy', 'Sandy', 'Clayey', 'Black', 'Red']
crop_types = ['Sugarcane', 'Cotton', 'Millets', 'Paddy', 'Pulses', 'Wheat', 'Tobacco', 'Barley', 'Oil seeds', 'Ground Nuts', 'Maize']
fertilizers = ['Urea', 'DAP', '14-35-14', '28-28', '17-17-17', '20-20', '10-26-26']

n_samples = 100
data = {
    'Temparature': np.random.randint(25, 39, n_samples),
    'Humidity': np.random.randint(50, 73, n_samples),
    'Moisture': np.random.randint(25, 66, n_samples),
    'Soil Type': np.random.choice(soil_types, n_samples),
    'Crop Type': np.random.choice(crop_types, n_samples),
    'Nitrogen': np.random.randint(0, 43, n_samples),
    'Potassium': np.random.randint(0, 20, n_samples),
    'Phosphorous': np.random.randint(0, 43, n_samples),
    'Fertilizer Name': np.random.choice(fertilizers, n_samples)
}

df = pd.DataFrame(data)
df.to_csv('Fertilizer Prediction.csv', index=False)
print("Fertilizer dataset created successfully!")
print(df.head())
