"""Placeholder demand forecasting module."""

from typing import Any


class DemandForecaster:
    """Stub forecaster for product-level demand prediction."""

    def __init__(self, model_name: str = "baseline") -> None:
        self.model_name = model_name
        self.is_trained = False

    def train(self, sales_data: Any) -> None:
        """Train the forecasting model on historical sales data."""
        # TODO: Implement preprocessing and model fitting.
        self.is_trained = True

    def predict(self, horizon_days: int = 7) -> list[float]:
        """Generate demand predictions for the given forecast horizon."""
        if not self.is_trained:
            raise RuntimeError("Model must be trained before calling predict().")
        return [0.0] * horizon_days
