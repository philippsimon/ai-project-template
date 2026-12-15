"""FastAPI application entry point: `uvicorn api.main:app`."""

from functools import lru_cache
from typing import Annotated

from fastapi import Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

from api.config import Settings, get_settings
from api.llm import ChatMessage, LLMClient, LLMError, build_llm_client
from api.prompts import load_prompt


class HealthResponse(BaseModel):
    status: str
    env: str


class ChatRequest(BaseModel):
    messages: list[ChatMessage] = Field(min_length=1)


class ChatResponse(BaseModel):
    reply: str


@lru_cache
def _cached_llm_client() -> LLMClient:
    return build_llm_client(get_settings())


def get_llm_client() -> LLMClient:
    """FastAPI dependency; override it in tests with a fake client."""
    return _cached_llm_client()


def create_app() -> FastAPI:
    settings = get_settings()
    app = FastAPI(title="API", version="0.0.0")
    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.cors_origins,
        allow_methods=["GET", "POST"],
        allow_headers=["Content-Type"],
    )

    @app.get("/api/health")
    def health(settings: Annotated[Settings, Depends(get_settings)]) -> HealthResponse:
        return HealthResponse(status="ok", env=settings.app_env)

    @app.post("/api/chat")
    async def chat(
        request: ChatRequest, llm: Annotated[LLMClient, Depends(get_llm_client)]
    ) -> ChatResponse:
        try:
            reply = await llm.complete(system=load_prompt("assistant"), messages=request.messages)
        except LLMError as exc:
            raise HTTPException(status_code=502, detail=str(exc)) from exc
        return ChatResponse(reply=reply)

    return app


app = create_app()
