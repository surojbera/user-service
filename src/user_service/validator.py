"""User validation logic.

This module contains intentional bugs for testing the autonomous agent:
1. Email validation doesn't handle None properly
2. Phone validation is missing
3. Age validation accepts negative numbers
"""

import re
from typing import List
from .models import User, ValidationError


def validate_user(user: User) -> List[str]:
    """
    Validate a user object.
    
    Args:
        user: User object to validate
        
    Returns:
        List of validation error messages (empty if valid)
    """
    errors = []
    
    # Validate username
    if not user.username or len(user.username) < 3:
        errors.append("Username must be at least 3 characters")
    
    # Validate email (BUG: doesn't handle None properly)
    if user.email:
        if not _is_valid_email(user.email):
            errors.append("Invalid email format")
    # Missing: Should check if email is None and add error
    
    # Validate phone (BUG: no validation at all)
    # TODO: Add phone number validation
    
    # Validate age (BUG: accepts negative ages)
    if user.age is not None:
        if user.age > 150:
            errors.append("Age must be 150 or less")
        # Missing: Should check if age < 0
    
    return errors


def _is_valid_email(email: str) -> bool:
    """
    Check if email format is valid.
    
    Args:
        email: Email address to validate
        
    Returns:
        True if valid, False otherwise
    """
    # Simple email validation
    pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    return re.match(pattern, email) is not None


def validate_email(email: Optional[str]) -> None:
    """
    Validate email address.
    
    Args:
        email: Email address to validate
        
    Raises:
        ValidationError: If email is invalid
    """
    # BUG: This will crash if email is None
    if not _is_valid_email(email):
        raise ValidationError("Invalid email format", field="email")


def validate_phone(phone: Optional[str]) -> None:
    """
    Validate phone number.
    
    Args:
        phone: Phone number to validate
        
    Raises:
        ValidationError: If phone is invalid
    """
    # BUG: No actual validation implemented
    pass


def validate_age(age: Optional[int]) -> None:
    """
    Validate age.
    
    Args:
        age: Age to validate
        
    Raises:
        ValidationError: If age is invalid
    """
    if age is None:
        return
    
    # BUG: Doesn't check for negative ages
    if age > 150:
        raise ValidationError("Age must be 150 or less", field="age")
