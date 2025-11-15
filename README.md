# Waha (WhatsApp HTTP API) para Deploy no Render

Este projeto fornece um `Dockerfile` para fazer o deploy da API [WAHA (WhatsApp HTTP API)](https://github.com/devlikeapro/waha) em plataformas como o Render.

## Como fazer o Deploy no Render

1.  **Fork este repositório.**
2.  No [Render](https://render.com/), crie um novo **"Web Service"**.
3.  Conecte o repositório que você acabou de "forkar".
4.  O Render irá detectar o `Dockerfile` automaticamente.
5.  Na seção de **"Environment Variables"**, adicione as seguintes variáveis:
    *   `WHATSAPP_HOOK_URL`: A URL do seu serviço que irá receber os webhooks (por exemplo, `https://seu-outro-servico.onrender.com/webhook`).
    *   `WHATSAPP_DEFAULT_ENGINE`: `GOWS` (ou outro de sua preferência).
    *   `WHATSAPP_HOOK_EVENTS`: `message` (ou os eventos que você desejar).
    *   `WAHA_NO_API_KEY`: `true`.
    *   `WAHA_DASHBOARD_NO_PASSWORD`: `true`.
    *   `WHATSAPP_SWAGGER_NO_PASSWORD`: `true`.
6.  Clique em **"Create Web Service"**. O Render irá construir a imagem Docker e iniciar o serviço.
7.  Após o deploy, você poderá acessar a interface do WAHA na URL fornecida pelo Render (por exemplo, `https://waha-service.onrender.com`) para escanear o QR Code e conectar seu WhatsApp.

## Desenvolvimento Local

Se você quiser testar localmente:

1.  **Construa a imagem Docker:**
    ```bash
    docker build -t waha-local .
    ```

2.  **Execute o container:**
    ```bash
    docker run -p 3000:3000 \
      -e WHATSAPP_HOOK_URL="http://localhost:5678/webhook" \
      waha-local
    ```
    *Nota: Este comando assume que você tem um serviço de webhook rodando localmente na porta `5678`.*
