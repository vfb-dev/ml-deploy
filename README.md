# Deploying a Customer Churn Model

A Flask API that serves a scikit-learn logistic regression model for predicting telecom customer churn.

## Run

From the project root, use `uv` with Python 3.13 or later to install the locked dependencies and start the API with the included model.

```bash
uv sync --locked
uv run python predict.py
```

In a second terminal, run the sample prediction from the project root.

```bash
uv run python predict-test.py
```

The `POST /predict` endpoint on port `9696` accepts customer data as JSON and returns `churn_probability` and a `churn` flag. The flag is `true` when the probability is at least 0.5.

To run the API with Docker, build the image and start the container.

```bash
docker build -t ml-deploy .
docker run --rm -p 127.0.0.1:9696:9696 ml-deploy
```

## Training

The training script uses the included dataset and reports ROC AUC from five-fold cross-validation and a held-out test set. Run it from the project root to retrain and replace `model_C1.0.bin`.

```bash
uv run python train-churn-model.py
```

## Author

vfb-dev - Building intelligent systems
