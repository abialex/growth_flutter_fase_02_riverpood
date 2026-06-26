# Portal Remoto 🛸

App de contenido de Rick and Morty construida con **Flutter + Riverpod 3**.

---

## API

Se consume la API pública y gratuita de Rick and Morty.

**Base URL:** `https://rickandmortyapi.com/api`

### Endpoints utilizados

#### Personajes — `/character`

| Método | Endpoint         | Descripción                    |
| ------ | ---------------- | ------------------------------ |
| GET    | `/character`     | Lista paginada de personajes   |
| GET    | `/character/:id` | Detalle de un personaje por ID |

**Filtro utilizado:** `name` — busca personajes por nombre.

```
GET https://rickandmortyapi.com/api/character?name=rick
```

> La API retorna `404` cuando no hay resultados para los filtros aplicados. La app lo trata como lista vacía, no como error.

---

## Stack técnico

| Capa       | Tecnología                  |
| ---------- | --------------------------- |
| UI         | Flutter                     |
| Estado     | Riverpod 3 (`@riverpod`)    |
| Navegación | Navigator                   |
| HTTP       | Dio + contrato `HttpClient` |
| Logging    | TalkerDioLogger             |
| Modelos    | freezed + json_serializable |
| Code gen   | build_runner                |

---

## Estructura del proyecto

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart        # Base URL y rutas de la API
│   ├── di/
│   │   └── di.dart                   # Inyección de dependencias (providers)
│   ├── errors/
│   │   └── api_exception.dart        # Excepción tipada para errores HTTP
│   └── network/
│       ├── http_client.dart          # Contrato abstracto del cliente HTTP
│       └── dio_client.dart           # Implementación con Dio
│
├── features/
│   └── characters/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── character_remote_data_source.dart
│       │   ├── models/
│       │   │   ├── character_model.dart
│       │   │   └── character_location_model.dart
│       │   └── repositories/
│       │       └── character_repository_impl.dart
│       │
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── character.dart
│       │   │   └── character_location.dart
│       │   ├── enums/
│       │   │   ├── character_status.dart   # + extensión color/label
│       │   │   └── character_gender.dart   # + extensión label
│       │   └── repositories/
│       │       └── character_repository.dart   # Contrato abstracto
│       │
│       └── presentation/
│           ├── providers/
│           │   ├── character_list_provider.dart    # AsyncNotifier + debounce
│           │   └── character_detail_provider.dart  # FutureProvider.family
│           ├── screens/
│           │   ├── character_list_screen.dart
│           │   └── character_detail_screen.dart
│           └── widgets/
│               ├── character_card.dart
│               ├── character_detail_header.dart
│               └── character_detail_info.dart
│
└── main.dart
```

---

## Flujo de datos

```
┌─────────────────────────────────┐
│         UI / Screen             │  ConsumerWidget
│   ref.watch(provider)           │
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│       Riverpod Provider         │  AsyncNotifier / FutureProvider
│   AsyncValue<List<Character>>   │
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│     CharacterRepository         │  contrato abstracto (domain)
│     « interface »               │
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│   CharacterRepositoryImpl       │  implementación (data)
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│  CharacterRemoteDataSource      │  parsea JSON → modelo freezed
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│         HttpClient              │  contrato abstracto (core)
│         « interface »           │
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│           DioClient             │  implementación con Dio
└────────────────┬────────────────┘
                 │
                 ▼
┌─────────────────────────────────┐
│      Rick & Morty API           │  rickandmortyapi.com
└─────────────────────────────────┘
```

---

## Correr el proyecto

```bash
# Instalar dependencias
flutter pub get

# Generar código (freezed + riverpod)
dart run build_runner build --delete-conflicting-outputs

# Correr la app
flutter run
```
