FROM python:3.13-slim
COPY requirements.txt /srv/requirements.txt
RUN pip install --no-cache-dir -r /srv/requirements.txt && useradd --system --uid 10001 app
COPY main.py /srv/main.py
USER app
# Polling: change notices do not cross from a Windows folder into the container.
ENV WATCHFILES_FORCE_POLLING=true PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
CMD ["uvicorn", "main:app", "--app-dir", "/srv", "--host", "0.0.0.0", "--port", "8000", "--reload", "--reload-dir", "/code"]
