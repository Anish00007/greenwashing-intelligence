def health_check() -> dict[str, str]:
    """Return the basic health status of the application."""
    return {
        "application": "Greenwashing Intelligence",
        "status": "healthy",
        "environment": "Docker Development",
    }


if __name__ == "__main__":
    print(health_check())
