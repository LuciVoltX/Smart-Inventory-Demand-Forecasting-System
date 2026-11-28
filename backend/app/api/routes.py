from fastapi import APIRouter

router = APIRouter()


@router.get("/", tags=["Root"])
def api_root() -> dict[str, str]:
    """Placeholder root endpoint for API v1."""
    return {"message": "Smart Inventory & Demand Forecasting API v1"}
