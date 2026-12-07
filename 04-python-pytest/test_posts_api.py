import requests

BASE_URL = "https://jsonplaceholder.typicode.com"


def test_get_posts_returns_successful_response():
    response = requests.get(f"{BASE_URL}/posts", timeout=10)

    assert response.status_code == 200
    assert isinstance(response.json(), list)
    assert len(response.json()) > 0


def test_get_existing_post_contains_expected_fields():
    response = requests.get(f"{BASE_URL}/posts/1", timeout=10)

    assert response.status_code == 200
    post = response.json()
    assert post["id"] == 1
    assert "title" in post
    assert "body" in post
    assert "userId" in post


def test_get_missing_post_returns_not_found():
    response = requests.get(f"{BASE_URL}/posts/999999", timeout=10)

    assert response.status_code == 404


def test_create_post_returns_submitted_data():
    payload = {
        "title": "QA practice post",
        "body": "Created while learning API testing.",
        "userId": 1,
    }
    response = requests.post(f"{BASE_URL}/posts", json=payload, timeout=10)

    assert response.status_code == 201
    created_post = response.json()
    assert created_post["title"] == payload["title"]
    assert created_post["body"] == payload["body"]
    assert created_post["userId"] == payload["userId"]
    assert "id" in created_post
