@echo off
echo "Installation de Consul..."
if not exist "consul\consul.exe" (
    echo "Téléchargement de Consul v1.15.3..."
    curl -L -o consul.zip https://releases.hashicorp.com/consul/1.15.3/consul_1.15.3_windows_amd64.zip
    powershell -Command "Expand-Archive -Path 'consul.zip' -DestinationPath 'consul' -Force"
    del consul.zip
    echo "Consul installé avec succès!"
) else (
    echo "Consul est déjà installé."
)

echo "Démarrage de Consul en mode développement..."
cd consul
consul.exe agent -dev
pause
