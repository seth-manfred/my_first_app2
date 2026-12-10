# Lab 2 — Dart exercises (steps 1 to 4)

All programs were run in DartPad (dartpad.dev).

## Step 1 — Named parameters with `required` and a default value

```dart
double price({required double unit, required int quantity, double discount = 0}) {
  return unit * quantity * (1 - discount);
}

void main() {
  print(price(unit: 500, quantity: 3));                  // default discount (0)
  print(price(unit: 750, quantity: 2, discount: 0.1));
  print(price(quantity: 4, unit: 200, discount: 0.25));  // order does not matter
}
```

Output:
```
1500.0
1350.0
600.0
```

**Explanation.** The parameters are inside `{ }`, so they are named and passed by name, in any order. `required` forces the caller to give `unit` and `quantity`; `discount` is optional and defaults to `0`. The result is a `double` because `unit` is a `double`.

## Step 2 — Null safety with `String?` and `??`

```dart
String? findTown(String code) {
  const towns = {'YDE': 'Yaoundé', 'DLA': 'Douala', 'BFS': 'Bafoussam'};
  return towns[code]; // a missing key gives null
}

void main() {
  print(findTown('YDE') ?? 'unknown');
  print(findTown('XYZ') ?? 'unknown');
}
```

Output:
```
Yaoundé
unknown
```

**Explanation.** The return type `String?` says the function may return `null`. Looking up a missing key in a `Map` returns `null`. The `??` operator uses the right-hand value when the left side is `null`, so the program can never crash. I avoided `!`, which would crash on an unknown code.

## Step 3 — `where`, `map` and `fold`

```dart
void main() {
  final prices = [300, 750, 1200, 450, 2000];

  final above500 = prices.where((p) => p > 500).toList();
  final increased = above500.map((p) => (p * 1.1).round()).toList();
  final total = increased.fold<int>(0, (sum, p) => sum + p);

  print(above500);
  print(increased);
  print(total);
}
```

Output:
```
[750, 1200, 2000]
[825, 1320, 2200]
4345
```

**Explanation.** `where` keeps only the elements that pass the test (`p > 500`). `map` transforms each kept price (+10 %); I use `round()` because `p * 1.1` is a `double` and can show rounding noise such as `825.0000000000001`. `fold` starts at `0` and adds every value to get one total.

## Step 4 — A class with a `const` constructor, a getter, a method, and an async function

```dart
class Product {
  final String name;
  final int price;

  const Product(this.name, this.price);

  bool get isExpensive => price > 1000;

  String describe() => '$name: $price XAF${isExpensive ? ' (expensive)' : ''}';
}

Future<String> fetchMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Data received from the server';
}

Future<void> main() async {
  const rice = Product('Rice', 750);
  const oil = Product('Oil', 1500);
  print(rice.describe());
  print(oil.describe());

  print('Loading...');
  final message = await fetchMessage();
  print(message);
}
```

Output (the last line appears after one second):
```
Rice: 750 XAF
Oil: 1500 XAF (expensive)
Loading...
Data received from the server
```

**Explanation.** The fields are `final` and the constructor is `const`, so `Product('Rice', 750)` can be a compile-time constant. `isExpensive` is a getter: a computed property used without parentheses. `describe()` is a method. `fetchMessage` is `async` and returns a `Future<String>`; `await` pauses only `main` for one second, not the whole program, and `main` itself must be `async` to use `await`.
