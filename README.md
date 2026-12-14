# 🧱 BLoC with Clean Architecture

A Flutter practice project where I build the same feature pattern four times, to learn **Clean Architecture** with **BLoC**, **Retrofit** and **get_it** step by step. Data comes from the free [JSONPlaceholder](https://jsonplaceholder.typicode.com/) API.

## Features

Each feature is a full vertical slice (data → domain → presentation):

| Feature | Endpoint | Screen |
|---|---|---|
| `feature_get_post` | `/posts` | List of posts |
| `feature_get_comments` | `/comments` | List of comments |
| `feature_get_todo` | `/todos` | Todo list (the screen `main.dart` opens) |
| `feature_get_user` | `/users` | List of users |

## Architecture

```
lib/
├── core/                        # constants (base URL)
├── injection_container.dart     # get_it registrations
└── features/<feature>/
    ├── data/
    │   ├── data_source/         # Retrofit API service (+ generated .g.dart)
    │   ├── model/               # JSON models
    │   └── repository/          # repository implementation
    ├── domain/
    │   ├── entity/              # plain entities
    │   ├── repository/          # repository contract
    │   └── usecase/             # one use case per action
    └── presentation/
        ├── bloc/                # event · state · bloc
        └── pages/               # UI
```

The order I follow for each new feature is written down in [`lib/Bloc_Orderds.txt`](lib/Bloc_Orderds.txt): entity → domain repo → model → API service → data repo → use case → BLoC (state, event, bloc) → main → presentation.

**Stack:** Flutter · flutter_bloc · Dio · Retrofit + retrofit_generator · get_it · equatable · build_runner

## Run it

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

To open another feature, switch the commented `MyApp` block in `lib/main.dart`.

---

Made by **[Parsa Banitaba](https://parsabanitaba.ir)** · [LinkedIn](https://www.linkedin.com/in/parsabanitaba/)
