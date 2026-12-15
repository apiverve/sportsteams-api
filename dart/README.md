# Sports Teams API - Dart/Flutter Client

Sports Teams returns facts about every current team in the NBA, NFL, MLB, NHL, MLS and WNBA: league, sport, city, home venue and year founded. Search by team name, nickname or city, or list every team in a league. Paid plans add venue capacity, the official website and team nicknames. Facts only: no live scores, schedules or player stats.

[![pub package](https://img.shields.io/pub/v/apiverve_sportsteams.svg)](https://pub.dev/packages/apiverve_sportsteams)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Sports Teams API](https://apiverve.com/marketplace/sportsteams?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_sportsteams: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_sportsteams/apiverve_sportsteams.dart';

void main() async {
  final client = SportsteamsClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'name': 'Lakers',
      'league': 'nba'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Lakers",
    "league": null,
    "count": 1,
    "teams": [
      {
        "id": "tm_0soq2b34",
        "name": "Los Angeles Lakers",
        "league": "NBA",
        "leagueName": "National Basketball Association",
        "sport": "basketball",
        "city": "Los Angeles",
        "venue": "Crypto.com Arena",
        "founded": 1946,
        "description": "American professional basketball team",
        "capacity": 19060,
        "website": "http://www.nba.com/lakers/",
        "nicknames": [
          "Lakers",
          "Purple and Gold",
          "L.A. Lakers",
          "LA Lakers",
          "Minneapolis Lakers",
          "The Lake Show"
        ]
      }
    ],
    "dataAsOf": "2026-12-04"
  }
}
```

## API Reference

- **API Home:** [Sports Teams API](https://apiverve.com/marketplace/sportsteams?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/sportsteams](https://docs.apiverve.com/ref/sportsteams?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
