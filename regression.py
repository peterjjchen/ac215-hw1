from sklearn.linear_model import LinearRegression
from sklearn import datasets

diabetes_X, diabetes_y = datasets.load_diabetes(return_X_y=True)

model = LinearRegression().fit(diabetes_X, diabetes_y)

print(f"Model coefficients: {model.coef_}")
print(f"Model Intercept: {model.intercept_}")
print(f"Model Score: {model.score(diabetes_X, diabetes_y)}\n")

y_pred = model.predict(diabetes_X)
print(f"Model predictions: {y_pred}")