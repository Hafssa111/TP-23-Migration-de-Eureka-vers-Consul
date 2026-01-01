# Installation de Consul

## Méthode 1 : Téléchargement automatique (Recommandé)

### Windows
```bash
# Télécharger Consul v1.15.3
curl -L -o consul.zip https://releases.hashicorp.com/consul/1.15.3/consul_1.15.3_windows_amd64.zip

# Extraire
powershell -Command "Expand-Archive -Path 'consul.zip' -DestinationPath 'consul' -Force"

# Nettoyer
rm consul.zip
```

### Linux/macOS
```bash
# Télécharger
curl -L -o consul.zip https://releases.hashicorp.com/consul/1.15.3/consul_1.15.3_linux_amd64.zip

# Extraire
unzip consul.zip -d consul/

# Nettoyer
rm consul.zip
```

## Méthode 2 : Manuel

1. Aller sur https://www.consul.io/downloads
2. Télécharger la version correspondant à votre OS
3. Extraire dans le dossier `consul/`
4. Ajouter au PATH si nécessaire

## Vérification
```bash
consul version
# Devrait afficher : Consul v1.15.3
```

## Démarrage
```bash
cd consul
consul agent -dev
```

Consul sera accessible sur : http://localhost:8500
