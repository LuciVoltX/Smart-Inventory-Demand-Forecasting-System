from pydantic import BaseModel


class ProductBase(BaseModel):
    """Base schema for inventory products."""

    sku: str
    name: str
    category: str
    unit_price: float
    current_stock: int
    reorder_level: int
