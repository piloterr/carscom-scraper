<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=carscom-scraper"><img src="images/banner.png" alt="Cars.com Scraper API by Piloterr – scrape Cars.com data as JSON" width="100%"></a>
</p>

# Cars.com Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Cars.com Scraper API** lets you extract public data from Cars.com as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Cars.com Ad API** — Get one Cars.com vehicle ad from its URL: make, model, year, price, mileage, drivetrain, seller, address and seller notes.
- **Cars.com Search API** — Search Cars.com by keyword or search URL and get vehicle listings with price, mileage, drivetrain, dealer, location and next page.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Cars.com Ad API](#carscom-ad-api) | `/v2/carscom/ad` | 200 | Get one Cars.com vehicle ad from its URL |
| [Cars.com Search API](#carscom-search-api) | `/v2/carscom/search` | 200 | Search Cars.com by keyword or search URL and get vehicle listings with price, mileage, drivetrain, dealer, location and next page. |

## Table of contents

- [How it works](#how-it-works)
- [Cars.com Ad API](#carscom-ad-api)
- [Cars.com Search API](#carscom-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Cars.com Ad API

Get one Cars.com vehicle ad from its URL: make, model, year, price, mileage, drivetrain, seller, address and seller notes.

`GET | POST https://api.piloterr.com/v2/carscom/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one vehicle ad on cars.com, containing /vehicledetail/ followed by the ad identifier. Up to 500 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/carscom/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CarsComAd = {
  id?: string;
  url?: string;
  body?: string;
  fuel?: string;
  make?: string;
  name?: string;
  trim?: string;
  year?: number;
  color?: string;
  image?: string;
  model?: string;
  price?: number;
  address?: string;
  mileage?: number;
  currency?: string;
  location?: string;
  certified?: boolean;
  drivetrain?: string;
  stock_type?: string;
  description?: string;
  seller_name?: string;
  seller_phone?: string;
  transmission?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/",
});

const response = await fetch(`https://api.piloterr.com/v2/carscom/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CarsComAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/carscom/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "b78ea664-0a57-4761-aba4-c487c6e48f58",
  "url": "https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/",
  "body": "SUV",
  "fuel": "Gasoline",
  "make": "Nissan",
  "name": "2025 Nissan Kicks SR",
  "trim": "SR",
  "year": 2025,
  "color": "Yuzu Yellow Metallic/Super Black",
  "image": "https://platform.cstatic-images.com/in/v2/dd56b598-9e74-58c3-b3e8-2c623780b8ed/52a6ba65-4333-4b82-bec9-955a856058b6/qVoGWcSX3e4EBFhzninIY…",
  "model": "Kicks",
  "price": 25000,
  "address": "1600 W North Ave, Melrose Park, IL 60160",
  "mileage": 7501,
  "currency": "USD",
  "location": "Melrose Park, IL",
  "certified": true,
  "drivetrain": "All-wheel Drive",
  "stock_type": "Used",
  "description": "Certified. Yuzu Yellow Metallic/Super Black 2025 Nissan Kicks SR AWD CVT with Xtronic 2.0L DOHC NISSAN CERTIFIED, CARFAX CERTIFIED, LOW L…",
  "seller_name": "example",
  "seller_phone": "(888) 241-0349",
  "transmission": "CVT with Xtronic",
  "price_display": "$25,000",
  "mileage_display": "7,501 mi"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad identifier, as found in the ad URL. |
| `url` | string | URL of the ad. |
| `body` | string | Body style, such as SUV. |
| `fuel` | string | Fuel type. |
| `make` | string | Vehicle make. |
| `name` | string | Year, make, model and trim in one line. |
| `trim` | string | Trim level. |
| `year` | integer | Model year. |
| `color` | string | Exterior colour. |
| `image` | string | URL of one photo of the vehicle. |
| `model` | string | Vehicle model. |
| `price` | integer | Asking price as a number, in US dollars. |
| `address` | string | Street address found on the page. |
| `mileage` | integer | Odometer reading in miles. |
| `currency` | string | Currency code, USD. |
| `location` | string | City and state of the seller. |
| `certified` | boolean | True for a certified pre-owned vehicle. |
| `drivetrain` | string | Driven wheels, such as All-wheel Drive. |
| `stock_type` | string | Stock category, such as Used. |
| `description` | string | Seller notes, as plain text. |
| `seller_name` | string | Name of the seller or dealership. |
| `seller_phone` | string | Phone number of the seller. |
| `transmission` | string | Gearbox. |
| `price_display` | string | Price with the dollar sign and thousands separators. |
| `mileage_display` | string | Odometer reading with its unit. |

## Cars.com Search API

Search Cars.com by keyword or search URL and get vehicle listings with price, mileage, drivetrain, dealer, location and next page.

`GET | POST https://api.piloterr.com/v2/carscom/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or the URL of a search page on cars.com (not a single ad). Up to 400 characters. A keyword is added to a used-car search around ZIP code 60606. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/carscom/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.cars.com/shopping/results/?stock_type=used&zip=60606",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CarsComSearch = {
  results?: {
    id?: string;
    url?: string;
    body?: string;
    fuel?: string;
    make?: string;
    name?: string;
    trim?: string;
    year?: number;
    color?: string;
    image?: string;
    model?: string;
    price?: number;
    mileage?: number;
    currency?: string;
    location?: string;
    certified?: boolean;
    drivetrain?: string;
    stock_type?: string;
    seller_name?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.cars.com/shopping/results/?stock_type=used&zip=60606",
});

const response = await fetch(`https://api.piloterr.com/v2/carscom/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CarsComSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/carscom/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.cars.com/shopping/results/?stock_type=used&zip=60606"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "b78ea664-0a57-4761-aba4-c487c6e48f58",
      "url": "https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/",
      "body": "SUV",
      "fuel": "Gasoline",
      "make": "Nissan",
      "name": "2025 Nissan Kicks SR",
      "trim": "SR",
      "year": 2025,
      "color": "yellow",
      "image": "https://platform.cstatic-images.com/in/v2/dd56b598-9e74-58c3-b3e8-2c623780b8ed/2bf56a87-a725-4eca-852b-ce04b2517ce6/thxtmmTHTbSWoV-aGoA-i…",
      "model": "Kicks",
      "price": 25000,
      "mileage": 7501,
      "currency": "USD",
      "location": "Melrose Park, IL",
      "certified": true,
      "drivetrain": "All-wheel Drive",
      "stock_type": "Used",
      "seller_name": "example",
      "price_display": "$25,000",
      "mileage_display": "7,501 mi"
    }
  ],
  "pagination": {
    "next": "https://www.cars.com/shopping/results/?stock_type=used&zip=60606&page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 416,
    "total_results": 10000
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings: id, name, url, price, price_display, currency, year, mileage, mileage_display, make, model, trim, fuel, body, drivetrain, color, certified, stock_type |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].body` | string |  |
| `results[].fuel` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].trim` | string |  |
| `results[].year` | integer |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].certified` | boolean |  |
| `results[].drivetrain` | string |  |
| `results[].stock_type` | string |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page, total_results and total_pages as given by Cars.com, and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Cars.com plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Cars.com?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/carscom/ad` **200**, `/v2/carscom/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper) for plans.

### What data does the Cars.com API return?

Each endpoint returns structured JSON: **Cars.com Ad** — `id`, `url`, `body`, `fuel`, `make`, `name`; **Cars.com Search** — `results[]`, `results[].id`, `results[].url`, `results[].body`, `results[].fuel`, `results[].make`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=carscom-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=carscom-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=carscom-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Cars.com is a trademark of its respective owner. This repository is not affiliated with or endorsed by Cars.com. Examples are released under the MIT license.</sub>
