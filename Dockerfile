FROM ollama/ollama:latest

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_MODELS=/models

EXPOSE 11434

VOLUME ["/models"]

CMD ["serve"]

RUN ollama pull llama3.2 || true