#FROM alpine:latest
#WORKDIR /app
#
## Install dependencies
#RUN apk add --no-cache curl docker-cli netcat-openbsd
#
#COPY healer.sh .
#RUN chmod +x healer.sh
#
#CMD ["sh", "./healer.sh"]


FROM alpine:latest
WORKDIR /app

# Install dependencies
RUN apk add --no-cache curl docker-cli netcat-openbsd

# Copy script
COPY healer.sh .
RUN chmod +x healer.sh

# Start healer service
CMD ["sh", "./healer.sh"]
