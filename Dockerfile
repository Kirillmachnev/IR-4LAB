
FROM python:3.11-slim

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -r requirements.txt
RUN pip install -e .

CMD ["python", "-c", "from math_utils.calculator import add; print(add(2, 3))"]
