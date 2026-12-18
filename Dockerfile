FROM ghcr.io/mi-org/mi-app:latest

RUN pip install --no-cache-dir \
    opentelemetry-distro \
    opentelemetry-exporter-otlp

RUN opentelemetry-bootstrap -a install

EXPOSE 5000
ENTRYPOINT ["opentelemetry-instrument"]
CMD ["python","app.py"]
