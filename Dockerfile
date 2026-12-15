FROM ghcr.io/xtls/xray-core:latest

RUN mkdir -p /etc/xray && \
    printf '{\n\
      "inbounds": [{\n\
        "port": 8080,\n\
        "protocol": "vless",\n\
        "settings": {\n\
          "clients": [{"id": "d8942702-450b-422b-9b7a-632319205541"}],\n\
          "decryption": "none"\n\
        },\n\
        "streamSettings": {\n\
          "network": "ws",\n\
          "wsSettings": {"path": "/ws"}\n\
        }\n\
      }],\n\
      "outbounds": [{"protocol": "freedom"}]\n\
    }' > /etc/xray/config.json

EXPOSE 8080
CMD ["run", "-c", "/etc/xray/config.json"]
