FROM codercom/code-server:latest

USER root

RUN curl -LO https://go.dev/dl/go1.27.5.linux-amd64.tar.gz && \
    tar -C /usr/local -xzf go1.27.5.linux-amd64.tar.gz && \
    rm go1.27.5.linux-amd64.tar.gz

ENV PATH="/usr/local/go/bin:${PATH}"
ENV GOPATH="/home/coder/go"

USER coder

COPY ./docker/entrypoint.sh /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["/usr/bin/code-server", "--bind-addr", "0.0.0.0:8080", "."]
