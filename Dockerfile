FROM devlikeapro/waha:latest

# Defina as variáveis de ambiente para a configuração do WAHA.
# IMPORTANTE: A variável WHATSAPP_HOOK_URL deve ser substituída
# no seu ambiente de produção (como o Render) pela URL do seu serviço de webhook.
ENV WHATSAPP_HOOK_URL="http://host.docker.internal:5678/webhook/webhook"
ENV WHATSAPP_DEFAULT_ENGINE="GOWS"
ENV WHATSAPP_HOOK_EVENTS="message"
ENV WAHA_NO_API_KEY="true"
ENV WAHA_DASHBOARD_NO_PASSWORD="true"
ENV WHATSAPP_SWAGGER_NO_PASSWORD="true"

# A imagem base já define o CMD (comando para iniciar o serviço),
# então você não precisa especificá-lo novamente. A porta 3000 também já é exposta.
