"""User data models."""

from dataclasses import dataclass
from typing import Optional


@dataclass
class User:
    """User model."""
    
    username: str
    email: Optional[str] = None
    phone: Optional[str] = None
    age: Optional[int] = None
    
    def __post_init__(self):
        """Validate user data after initialization."""
        if not self.username:
            raise ValueError("Username is required")


class ValidationError(Exception):
    """Custom exception for validation errors."""
    
    def __init__(self, message: str, field: Optional[str] = None):
        self.message = message
        self.field = field
        super().__init__(self.message)
