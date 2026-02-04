"""Tests for user validation logic."""

import pytest
from src.user_service.models import User, ValidationError
from src.user_service.validator import (
    validate_user,
    validate_email,
    validate_phone,
    validate_age
)


class TestValidateUser:
    """Tests for validate_user function."""
    
    def test_valid_user(self):
        """Test validation of a valid user."""
        user = User(
            username="johndoe",
            email="john@example.com",
            phone="+1234567890",
            age=30
        )
        errors = validate_user(user)
        assert len(errors) == 0
    
    def test_short_username(self):
        """Test validation fails for short username."""
        user = User(username="ab")
        errors = validate_user(user)
        assert "Username must be at least 3 characters" in errors
    
    def test_invalid_email(self):
        """Test validation fails for invalid email."""
        user = User(username="johndoe", email="invalid-email")
        errors = validate_user(user)
        assert "Invalid email format" in errors
    
    def test_age_too_high(self):
        """Test validation fails for age > 150."""
        user = User(username="johndoe", age=200)
        errors = validate_user(user)
        assert "Age must be 150 or less" in errors
    
    # Note: Missing tests for bugs that need to be fixed:
    # - test_null_email (should fail but doesn't exist)
    # - test_invalid_phone (no validation exists)
    # - test_negative_age (should fail but doesn't exist)


class TestValidateEmail:
    """Tests for validate_email function."""
    
    def test_valid_email(self):
        """Test valid email passes validation."""
        # Should not raise
        validate_email("john@example.com")
    
    def test_invalid_email_raises(self):
        """Test invalid email raises ValidationError."""
        with pytest.raises(ValidationError) as exc_info:
            validate_email("invalid-email")
        assert "Invalid email format" in str(exc_info.value)
    
    # Note: Missing test for None email (will crash with current code)
    # def test_none_email_raises(self):
    #     """Test None email raises ValidationError."""
    #     with pytest.raises(ValidationError):
    #         validate_email(None)


class TestValidatePhone:
    """Tests for validate_phone function."""
    
    # Note: No tests because function has no implementation
    # These tests should be added when phone validation is implemented
    pass


class TestValidateAge:
    """Tests for validate_age function."""
    
    def test_valid_age(self):
        """Test valid age passes validation."""
        # Should not raise
        validate_age(30)
    
    def test_none_age(self):
        """Test None age is allowed."""
        # Should not raise
        validate_age(None)
    
    def test_age_too_high_raises(self):
        """Test age > 150 raises ValidationError."""
        with pytest.raises(ValidationError) as exc_info:
            validate_age(200)
        assert "Age must be 150 or less" in str(exc_info.value)
    
    # Note: Missing test for negative age (should fail but doesn't exist)
    # def test_negative_age_raises(self):
    #     """Test negative age raises ValidationError."""
    #     with pytest.raises(ValidationError):
    #         validate_age(-5)
