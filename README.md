<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=macys-scraper"><img src="images/banner.png" alt="Macy's Scraper API by Piloterr – scrape Macy's data as JSON" width="100%"></a>
</p>

# Macy's Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Macy's Scraper API** lets you extract public data from Macy's as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Macy's Product API** — Get a Macy's product from its URL or numeric id: title, brand, selling price, original price, images, colors and size stock.
- **Macy's Search API** — Search Macy's by keyword or macys.com URL and get product cards with brand, color, selling price, original price and link.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Macy's Product API](#macys-product-api) | `/v2/macys/product` | 100 | Get a Macy's product from its URL or numeric id |
| [Macy's Search API](#macys-search-api) | `/v2/macys/search` | 100 | Search Macy's by keyword or macys.com URL and get product cards with brand, color, selling price, original price and link. |

## Table of contents

- [How it works](#how-it-works)
- [Macy's Product API](#macys-product-api)
- [Macy's Search API](#macys-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Macy's Product API

Get a Macy's product from its URL or numeric id: title, brand, selling price, original price, images, colors and size stock.

`GET | POST https://api.piloterr.com/v2/macys/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL on macys.com, or a numeric product id. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed product. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/macys/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.macys.com/shop/product/levis-mens-extra-baggy-jeans?ID=23737111",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MacySProduct = {
  id?: string;
  url?: string;
  brand?: string;
  color?: string;
  price?: number;
  sizes?: {
    size?: string;
    in_stock?: boolean;
  }[];
  title?: string;
  images?: string[];
  currency?: string;
  price_display?: string;
  compare_at_price?: number;
};

const params = new URLSearchParams({
  "query": "https://www.macys.com/shop/product/levis-mens-extra-baggy-jeans?ID=23737111",
});

const response = await fetch(`https://api.piloterr.com/v2/macys/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MacySProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/macys/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.macys.com/shop/product/levis-mens-extra-baggy-jeans?ID=23737111"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "28944131",
  "url": "https://www.macys.com/shop/product/cupshe-womens-off-the-shoulder-lace-trim-a-line-midi-dress?ID=28944131",
  "brand": "Cupshe",
  "color": "Black",
  "price": 53.99,
  "sizes": [
    {
      "size": "L",
      "in_stock": true
    },
    {
      "size": "M",
      "in_stock": true
    }
  ],
  "title": "Women's Off-the-Shoulder Lace-Trim A-Line Midi Dress",
  "images": [
    "https://slimages.macysassets.com/is/image/MCY/products/7/optimized/39954387_fpx.tif",
    "https://slimages.macysassets.com/is/image/MCY/products/4/optimized/39954384_fpx.tif"
  ],
  "currency": "USD",
  "price_display": "$53.99",
  "compare_at_price": 59.99
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Macy's product id. |
| `url` | string | URL of the product page. |
| `brand` | string | Brand of the product. |
| `color` | string | Color name, or several names separated by commas. |
| `price` | number | Selling price in the page currency. |
| `sizes[]` | object[] | Sizes, each with size and in_stock. |
| `sizes[].size` | string |  |
| `sizes[].in_stock` | boolean |  |
| `title` | string | Name of the product. |
| `images` | string[] | Image URLs of the product. |
| `currency` | string | ISO currency code, usually USD. |
| `price_display` | string | Selling price formatted with its currency. |
| `compare_at_price` | number | Higher struck-through price, or null when none is shown. |

## Macy's Search API

Search Macy's by keyword or macys.com URL and get product cards with brand, color, selling price, original price and link.

`GET | POST https://api.piloterr.com/v2/macys/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a macys.com URL. Another domain is rejected. |
| `page` | number | — | Page number, starting at 1. Page 2 uses /Pageindex/2. |
| `return_page_source` | boolean | — | Return the page HTML instead of the parsed search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/macys/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "red dress",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MacySSearch = {
  results?: {
    id?: string;
    url?: string;
    brand?: string;
    color?: string;
    image?: string;
    price?: number;
    title?: string;
    price_display?: string;
    compare_at_price?: number;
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
  "query": "red dress",
});

const response = await fetch(`https://api.piloterr.com/v2/macys/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MacySSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/macys/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "red dress"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "23737111",
      "url": "https://www.macys.com/shop/product/levis-mens-extra-baggy-jeans?ID=23737111",
      "brand": "Levi's",
      "color": "Wherever You Are",
      "image": "https://slimages.macysassets.com/is/image/MCY/products/1/optimized/35103701_fpx.tif",
      "price": 44.97,
      "title": "Men's Extra Baggy Jeans",
      "price_display": "$44.97",
      "compare_at_price": 74.95
    }
  ],
  "pagination": {
    "next": "https://www.macys.com/shop/featured/jeans/Pageindex/2",
    "page": 1,
    "per_page": 60,
    "total_pages": 114,
    "total_results": 6832
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Product cards, each with title, brand, url, image, id, color, price, price_display, compare_at_price and currency. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].brand` | string |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].price_display` | string |  |
| `results[].compare_at_price` | number |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the following page or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Macy's plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Macy's?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/macys/product` **100**, `/v2/macys/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper) for plans.

### What data does the Macy's API return?

Each endpoint returns structured JSON: **Macy's Product** — `id`, `url`, `brand`, `color`, `price`, `sizes[]`; **Macy's Search** — `results[]`, `results[].id`, `results[].url`, `results[].brand`, `results[].color`, `results[].image`.

### How do I paginate Macy's results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=macys-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=macys-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=macys-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Macy's is a trademark of its respective owner. This repository is not affiliated with or endorsed by Macy's. Examples are released under the MIT license.</sub>
