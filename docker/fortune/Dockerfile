FROM ubuntu:latest
RUN apt-get update; apt-get install -y fortune
COPY fortuneloop.sh /fortuneloop.sh
ENTRYPOINT ["./fortuneloop.sh"]