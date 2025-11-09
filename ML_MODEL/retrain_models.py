import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier
import pickle

print("Retraining Crop Recommendation Model...")
# Load crop dataset
crop_data = pd.read_csv("./dataset.csv")

# Prepare features and target
X = crop_data.drop('label', axis=1)
y = crop_data['label']

# Split data
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Train model
crop_classifier = DecisionTreeClassifier(random_state=42)
crop_classifier.fit(X_train, y_train)

# Save model
with open('./API/classifier.pkl', 'wb') as f:
    pickle.dump(crop_classifier, f)

print(f"Crop model trained! Accuracy: {crop_classifier.score(X_test, y_test):.4f}")
print("Model saved to ./API/classifier.pkl")

print("\nRetraining Fertilizer Recommendation Model...")
# Load fertilizer dataset (assuming it exists)
try:
    fert_data = pd.read_csv("./Fertilizer Prediction.csv")
    
    # Encode categorical variables
    soil_dict = {'Loamy': 1, 'Sandy': 2, 'Clayey': 3, 'Black': 4, 'Red': 5}
    crop_dict = {'Sugarcane': 1, 'Cotton': 2, 'Millets': 3, 'Paddy': 4, 'Pulses': 5, 
                 'Wheat': 6, 'Tobacco': 7, 'Barley': 8, 'Oil seeds': 9, 'Ground Nuts': 10, 'Maize': 11}
    
    fert_data['Soil_Num'] = fert_data['Soil Type'].map(soil_dict)
    fert_data['Crop_Num'] = fert_data['Crop Type'].map(crop_dict)
    fert_data = fert_data.drop(['Soil Type', 'Crop Type'], axis=1)
    
    # Prepare features and target
    X_fert = fert_data.drop('Fertilizer Name', axis=1)
    y_fert = fert_data['Fertilizer Name']
    
    # Split data
    X_train_f, X_test_f, y_train_f, y_test_f = train_test_split(X_fert, y_fert, test_size=0.2, random_state=42)
    
    # Train model
    fert_classifier = DecisionTreeClassifier(random_state=42)
    fert_classifier.fit(X_train_f, y_train_f)
    
    # Save model
    with open('./FertAPI/Fertclassifier.pkl', 'wb') as f:
        pickle.dump(fert_classifier, f)
    
    print(f"Fertilizer model trained! Accuracy: {fert_classifier.score(X_test_f, y_test_f):.4f}")
    print("Model saved to ./FertAPI/Fertclassifier.pkl")
except FileNotFoundError:
    print("Fertilizer dataset not found. Skipping fertilizer model retraining.")

print("\nModel retraining complete!")
