"""Placeholder service for inventory & demand forecasting operations."""


def get_placeholder_forecast(sku: str, horizon_days: int = 7) -> dict:
    """Return a stub forecast response until ML pipeline integration is complete."""
    return {
        "sku": sku,
        "horizon_days": horizon_days,
        "predicted_demand": [],
    }
