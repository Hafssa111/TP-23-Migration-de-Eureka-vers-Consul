# TP 23 : Migration de Eureka vers Consul

## 🎯 Objectif
Ce TP démontre la migration d'une architecture de microservices utilisant Eureka vers Consul pour la découverte de services.

## 🏗️ Architecture

### Services
- **SERVICE-CLIENT** : Gestion des clients (port 8081)
- **SERVICE-CAR** : Gestion des voitures (port 8082)
- **SERVICE-GATEWAY** : Passerelle API (port 8888)
- **Consul** : Service discovery et configuration (port 8500)

### Avant la migration
```
Eureka Server (8761)
    ↓
Service Client ← Eureka Client
Service Car ← Eureka Client
Service Gateway ← Eureka Client
```

### Après la migration
```
Consul (8500)
    ↓
Service Client ← Consul Discovery
Service Car ← Consul Discovery
Service Gateway ← Consul Discovery
```

## 🚀 Démarrage rapide

### Prérequis
- Java 17+
- Maven 3.6+
- Docker et Docker Compose (optionnel)

### 1. Démarrer Consul
```bash
./start_consul.bat
```
Consul sera accessible sur : http://localhost:8500

### 2. Démarrer les services
Ouvrir 3 terminaux séparés :

```bash
# Terminal 1
./start_client.bat

# Terminal 2  
./start_car.bat

# Terminal 3
./start_gateway.bat
```

### 3. Vérifier l'enregistrement
Ouvrir http://localhost:8500 et vérifier que les 3 services sont enregistrés :
- SERVICE-CLIENT
- SERVICE-CAR  
- SERVICE-GATEWAY

### 4. Tester les APIs
Via le Gateway (port 8888) :
- http://localhost:8888/api/client/**
- http://localhost:8888/api/car/**

Directement :
- http://localhost:8081/** (Client)
- http://localhost:8082/** (Car)

## 📋 Changements techniques

### Remplacement des dépendances
```xml
<!-- Avant -->
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>
</dependency>

<!-- Après -->
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-consul-discovery</artifactId>
</dependency>
```

### Configuration Consul
```yaml
spring:
  cloud:
    consul:
      host: localhost
      port: 8500
      discovery:
        service-name: ${spring.application.name}
```

### Annotations
```java
@SpringBootApplication
@EnableDiscoveryClient
public class ServiceApplication {
    // ...
}
```

## 🔍 Tests et validation

### Compilation
```bash
mvn clean compile -DskipTests
```
✅ Tous les services compilent avec succès

### Enregistrement Consul
Vérifier dans l'interface UI : http://localhost:8500/dc1/services

### Health Checks
Consul effectue automatiquement des health checks sur tous les services enregistrés.

## 📊 Avantages de Consul vs Eureka

| Caractéristique | Eureka | Consul |
|-----------------|---------|--------|
| Interface UI | Basique | Moderne et complète |
| Key-Value Store | ❌ | ✅ |
| Health Checks | Basiques | Avancés |
| Multi-protocole | HTTP | HTTP, DNS, gRPC |
| Intégration écosystème | Netflix OSS | HashiCorp Stack |
| Configuration centralisée | ❌ | ✅ |

## 🐛 Dépannage

### Consul ne démarre pas
- Vérifier que le port 8500 est libre
- Consul doit être dans le PATH ou utiliser le chemin complet

### Services ne s'enregistrent pas
- Vérifier la configuration dans `application.yml`
- Consul doit être démarré avant les services
- Vérifier les logs des services

### Gateway ne route pas
- Vérifier la configuration des routes dans `application.yml`
- Les services doivent être enregistrés dans Consul

## 📁 Structure du projet

```
├── consul/
│   └── consul.exe                    # Binaire Consul
├── ms_rest_template/
│   ├── client/                       # Service Client
│   ├── car/                         # Service Car
│   ├── gateway/                      # Service Gateway
│   └── server_eureka/               # Ancien serveur Eureka (obsolète)
├── start_consul.bat                  # Script démarrage Consul
├── start_client.bat                  # Script démarrage Client
├── start_car.bat                    # Script démarrage Car
├── start_gateway.bat                 # Script démarrage Gateway
├── MIGRATION_CONSUL.md             # Documentation technique détaillée
└── README.md                       # Ce fichier
```

## 🎓 Résultats d'apprentissage

✅ Compréhension de la découverte de services  
✅ Migration Eureka → Consul  
✅ Configuration Spring Cloud Consul  
✅ Configuration Spring Cloud Gateway  
✅ Health checks et monitoring  
✅ Architecture microservices  

## 🚀 Prochaines étapes

1. **Conteneurisation** : Créer des images Docker pour chaque service
2. **Docker Compose** : Orchestrer tout l'écosystème
3. **Configuration dynamique** : Utiliser le KV store de Consul
4. **Monitoring avancé** : Intégrer Prometheus/Grafana
5. **Sécurité** : Ajouter ACLs et TLS

---
**Auteur** : TP Migration Eureka vers Consul  
**Technologies** : Spring Boot, Spring Cloud, Consul, Maven  
**Version** : 1.0.0
