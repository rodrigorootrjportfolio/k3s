FROM python@sha256:5af92653e2ee4d7ccfb476eabd43dd7dc58a106b4cc5c956a2c520c1ce204ddb AS compile-image
RUN mkdir /app /asset
RUN apk add --no-cache \
    build-base \
    linux-headers \
    python3-dev \
    pcre-dev \
    libffi-dev
WORKDIR /app
COPY src/ .
RUN python3 -m venv /asset/ && /asset/bin/python -m pip install --upgrade pip
COPY assets/requirements.txt /app
RUN /asset/bin/pip install -r requirements.txt

FROM python@sha256:5af92653e2ee4d7ccfb476eabd43dd7dc58a106b4cc5c956a2c520c1ce204ddb AS run-image
WORKDIR /app
COPY --from=compile-image /app/ /app/
COPY --from=compile-image /asset/ /asset/
EXPOSE 5000
ENV PATH=$PATH:/asset/bin/

CMD ["/bin/sh","operador.sh"]