FROM ubuntu:latest
RUN apt-get update; apt-get install -y fortune
COPY fortuneloop-arg.sh /fortuneloop-arg.sh
ENTRYPOINT ["./fortuneloop-arg.sh"]