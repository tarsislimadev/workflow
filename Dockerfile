FROM python:alpine

RUN python -m pip install redis

RUN python -m pip install flask

RUN mkdir -p /var/www/uploads

WORKDIR /var/www/uploads

WORKDIR /app

COPY . .

CMD ["python", "-m", "flask", "--app", "main", "run"]

EXPOSE 5000
