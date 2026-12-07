# Démarre n8n en mode sécurisé (accessible uniquement depuis ce PC)
$env:N8N_LISTEN_ADDRESS = "127.0.0.1"
Write-Host "Protection active : N8N_LISTEN_ADDRESS = $env:N8N_LISTEN_ADDRESS"
n8n start