FROM python:3.11 AS builder 
WORKDIR /app
COPY requirement.txt .
RUN pip install --prefix=/install --no-cache-dir -r requirement.txt 
COPY app.py . 

FROM python:3.11 
WORKDIR /app 
COPY --from=builder /install /usr/local
COPY --from=builder /app . 
EXPOSE 5000
CMD ["python","app.py"]
