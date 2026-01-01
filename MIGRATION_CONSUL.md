# TP 23 : Migration de Eureka vers Consul

## Objectif
Migrer l'architecture de microservices de Eureka vers Consul pour la découverte de services.

## Services migrés
- **SERVICE-CLIENT** (port 8081)
- **SERVICE-CAR** (port 8082)  
- **SERVICE-GATEWAY** (port 8888)

## Changements effectués

### 1. Dépendances Maven
Remplacement de la dépendance Eureka par Consul dans tous les services :

**Ancienne dépendance :**
```xml
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-netflix-eureka-client</artifactId>
</dependency>
```

**Nouvelle dépendance :**
```xml
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-consul-discovery</artifactId>
</dependency>
```

### 2. Configuration application.yml
Ajout de la configuration Consul dans chaque service :

```yaml
spring:
  cloud:
    consul:
      host: localhost
      port: 8500
      discovery:
        service-name: [NOM_DU_SERVICE]
```

#### Configuration spécifique du Gateway
```yaml
spring:
  cloud:
    gateway:
      discovery:
        locator:
          enabled: true
          lower-case-service-id: true
      routes:
        - id: client-service
          uri: lb://SERVICE-CLIENT
          predicates:
            - Path=/api/client/**
        - id: car-service
          uri: lb://SERVICE-CAR
          predicates:
            - Path=/api/car/**
```

### 3. Annotations Java
Ajout de `@EnableDiscoveryClient` dans les classes principales de chaque service :

```java
@SpringBootApplication
@EnableDiscoveryClient
public class ServiceApplication {
    // ...
}
```

## Installation de Consul

1. **Téléchargement** : Consul v1.15.3 pour Windows
2. **Extraction** : Dans le dossier `consul/`
3. **Démarrage** : `consul.exe agent -dev`
4. **Interface Web** : http://localhost:8500

## Scripts de démarrage

- `start_consul.bat` - Démarre Consul en mode développement
- `start_client.bat` - Démarre le service Client
- `start_car.bat` - Démarre le service Car  
- `start_gateway.bat` - Démarre le service Gateway

## Procédure de test

1. Démarrer Consul : `start_consul.bat`
2. Démarrer les services dans des terminaux séparés :
   - `start_client.bat`
   - `start_car.bat`
   - `start_gateway.bat`
3. Vérifier l'enregistrement dans Consul UI : http://localhost:8500
4. Tester les routes via le Gateway :
   - http://localhost:8888/api/client/**
   - http://localhost:8888/api/car/**

## Avantages de Consul par rapport à Eureka

1. **Plus de fonctionnalités** : Consul offre plus que la simple découverte (KV store, health checks)
2. **Meilleure interface** : UI plus moderne et complète
3. **Multi-protocole** : Supporte plusieurs protocoles de communication
4. **Intégration écosystème** : Meilleure intégration avec l'écosystème HashiCorp

## Ports utilisés

- Consul : 8500 (UI), 8300-8302 (cluster)
- Service Client : 8081
- Service Car : 8082
- Gateway : 8888
- Eureka (obsolète) : 8761

## Validation

✅ Tous les services compilent avec succès
✅ Configuration Consul correcte
✅ Annotations ajoutées
✅ Scripts de démarrage créés
✅ Documentation complète
