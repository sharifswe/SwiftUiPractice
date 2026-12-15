# SwiftUiPractice

Учебный проект по SwiftUI. Каждая отдельная тема/урок в этом репозитории вынесена в **отдельную Git-ветку** (branch).

---

## Темы по веткам

### 1. Основы SwiftUI, списки и состояние (`@State`, `@Binding`, `@Environment`)

| Ветка | Тема | Что реализовано в ветке |
| --- | --- | --- |
| `hikes` | Основы UI, изображения, списки и навигация | `ContentView` с `ScrollView`, `AsyncImage`, `Image`, а также `HikesView` и `HikesDetailView` (`NavigationStack`, `NavigationLink`, `navigationDestination`, модель `Hikes`). |
| `state` | Начальная практика с UI и состоянием | Указывает на тот же коммит, что и ветка `hikes` (`HikesView`, `HikesDetailView`, `ContentView`). |
| `More-Examples-of-@State` | Работа с `@State` | `Toggle` с привязкой `$isOn` и изменением цвета фона и текста (`ON` / `OFF`). |
| `List-and-SwiftUI` | Динамический `List` | Ввод имени в `TextField`, добавление в массив `friends` по `.onSubmit` и отображение в `List`. |
| `Filtering-List-Using-Searchable` | Поиск и фильтрация списка | Модификатор `.searchable(text: $search)` и фильтрация массива `friends` через `.onChange(of: search)`. |
| `Understanding-and-Implementing-@Binding` | Передача состояния через `@Binding` | Родительская view хранит `@State isLightOn`, дочерняя `LightBublbView` получает `@Binding var isOn` и переключает свет. |
| `Understanding-@EnvironmentObject-(Pre-iOS-17)` | `@EnvironmentObject` (подход до iOS 17) | Класс `AppState: ObservableObject` с `@Published`, передача через `.environmentObject(AppState())` во вложенные view (`LightRoomView` → `LightBublbView`). |
| `Using-@Environment` | `@Observable` и `@Environment` (подход iOS 17+) | Макрос `@Observable` для `AppState`, чтение через `@Environment(AppState.self)` и привязка через `@Bindable` в `Toggle`. |

### 2. Сеть, JSON и архитектуры (MV / MVVM)

| Ветка | Тема | Что реализовано в ветке |
| --- | --- | --- |
| `weather-app` | Сетевые запросы `async/await` (Погода) | Поиск координат города и погоды: `GeoCodingClient`, `WeatherClient`, `APIEndpoints`, модели `Location` и `Weather`, `MeasurementFormatter`. |
| `Consuming-JSON-and-Displaying-Products-on-Screen-Using-MVVM` | Загрузка JSON по паттерну **MVVM** | `WebService`, модель `Product`, `ProductListViewModel` (`@StateObject` в `ContentView`, загрузка через `.task`). |
| `Consuming-JSON-and-Displaying-Products-on-Screen-Using-MV-Pattern` | Загрузка JSON по паттерну **MV** | Замена ViewModel на `StoreModel` с `@EnvironmentObject`, отображение цены товара через `NumberFormatter.currency`. |

### 3. Валидация форм

| Ветка | Тема | Что реализовано в ветке |
| --- | --- | --- |
| `Simple-Form-Validation` | Простая валидация формы | Проверка `email` и `password` (с `ValidatorHelper` / `isValidateEmail`) и блокировка кнопки через `.disabled(!isValidate)`. |
| `Form-Validation-with-Error-Messages-and-LoginFormError` | Вывод ошибок валидации | Структура `LoginFormError` с сообщениями об ошибках под полями `Email` и `SecureField("Password")`. |
| `Form-Validation-with-View-Model` | Валидация через `LoginState` и `enum` ошибок | Структура `LoginState` и `LoginError` (`CustomErrors/LoginError.swift`) для централизованной проверки полей. |

### 4. Coffee App, окружения и UI-тестирование

| Ветка | Тема | Что реализовано в ветке |
| --- | --- | --- |
| `coffee-app` | Приложение кофейни | `CoffeeModel`, модель `Order`, `Webservice`, список заказов `OrderCellView` с `accessibilityIdentifier` для элементов UI. |
| `Configuring-App-Environment-for-Testing` | Конфигурация окружений (`DEV` / `TEST`) | `Utils/AppEnvironment.swift` (`Configuration`) для переключения `baseURL` в зависимости от окружения запуска. |
| `Writing-End-to-End-Testing-for-No-Orders-Found` | E2E / UI-тесты | Состояние `"No orders found"` в `ContentView` и UI-тесты в `SwiftUIPracticeUITests` с передачей `launchEnvironment = ["ENV": "TEST"]`. |

### 5. Core Data (текущая основная ветка)

| Ветка | Тема | Что реализовано в ветке |
| --- | --- | --- |
| `main` | Core Data (Budget App) | Модель `BudgetModel.xcdatamodeld` (сущность `BudgetCategory`), `CoreDataManagers`, список категорий в `ContentView` (`@FetchRequest`) и форма добавления `AddBudgetCategoryView`. |

---

## Как открыть другую ветку в Xcode

1. Откройте навигатор **Source Control** в левой панели (`Cmd + 2`).
2. Перейдите во вкладку **Repositories** → раскройте **Branches** (или **Remotes → origin**).
3. Нажмите правой кнопкой мыши на нужную ветку и выберите **Switch...**.
