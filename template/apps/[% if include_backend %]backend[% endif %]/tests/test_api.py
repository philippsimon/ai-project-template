from fastapi.testclient import TestClient

from api.llm import FakeLLMClient, LLMError


def test_health(client: TestClient) -> None:
    response = client.get("/api/health")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"


def test_chat_returns_reply_and_uses_versioned_prompt(
    client: TestClient, fake_llm: FakeLLMClient
) -> None:
    response = client.post("/api/chat", json={"messages": [{"role": "user", "content": "hi"}]})

    assert response.status_code == 200
    assert response.json() == {"reply": "echo: hi"}
    system, messages = fake_llm.calls[0]
    assert "assistant" in system
    assert messages[0].content == "hi"


def test_chat_rejects_empty_conversation(client: TestClient) -> None:
    response = client.post("/api/chat", json={"messages": []})
    assert response.status_code == 422


def test_chat_maps_llm_errors_to_502(client: TestClient, fake_llm: FakeLLMClient) -> None:
    async def failing(**_: object) -> str:
        raise LLMError("nope")

    fake_llm.complete = failing  # type: ignore[method-assign]
    response = client.post("/api/chat", json={"messages": [{"role": "user", "content": "hi"}]})
    assert response.status_code == 502
