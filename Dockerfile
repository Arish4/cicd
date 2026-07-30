FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app                                                            
        
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# manage.py lives in mysite/, so run from there
WORKDIR /app/mysite

EXPOSE 9090

CMD ["python", "manage.py", "runserver", "0.0.0.0:9090"]