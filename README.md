<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=taaft-scraper"><img src="images/banner.png" alt="There's An AI For That Scraper API by Piloterr – scrape There's An AI For That data as JSON" width="100%"></a>
</p>

# There's An AI For That Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr There's An AI For That Scraper API** lets you extract public data from There's An AI For That as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **There's An AI For That Search API** — List AI tools on There's An AI For That for a task: names, websites, taglines, prices, ratings, views and saves, page by page.
- **There's An AI For That Tool API** — Get one AI tool from the There's An AI For That directory: pricing, rating, features and website, from its name or URL, to compare tools.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [There's An AI For That Search API](#theres-an-ai-for-that-search-api) | `/v2/taaft/search` | 100 | List AI tools on There's An AI For That for a task |
| [There's An AI For That Tool API](#theres-an-ai-for-that-tool-api) | `/v2/taaft/tool` | 100 | Get one AI tool from the There's An AI For That directory |

## Table of contents

- [How it works](#how-it-works)
- [There's An AI For That Search API](#theres-an-ai-for-that-search-api)
- [There's An AI For That Tool API](#theres-an-ai-for-that-tool-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## There's An AI For That Search API

List AI tools on There's An AI For That for a task: names, websites, taglines, prices, ratings, views and saves, page by page.

`GET | POST https://api.piloterr.com/v2/taaft/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Task keyword or task URL. A phrase such as email writer is read as the task email-writer. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/taaft/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "writing",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ThereSAnAiForThatSearch = {
  results?: {
    url?: string;
    icon?: string;
    name?: string;
    slug?: string;
    task?: string;
    price?: number;
    saves?: number;
    views?: number;
    rating?: number;
    country?: string;
    tagline?: string;
    tool_id?: string;
    website?: string;
    released?: string;
    task_url?: string;
    price_display?: string;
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
  "query": "writing",
});

const response = await fetch(`https://api.piloterr.com/v2/taaft/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ThereSAnAiForThatSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/taaft/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "writing"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://theresanaiforthat.com/ai/overleaf/",
      "icon": "https://media.theresanaiforthat.com/icons/overleaf.svg?height=207",
      "name": "Overleaf",
      "slug": "overleaf",
      "task": "Writing",
      "price": 21,
      "saves": 5,
      "views": 307,
      "rating": 0,
      "country": "United Kingdom",
      "tagline": "Write smarter with AI-powered LaTeX editing.",
      "tool_id": "383906",
      "website": "https://www.overleaf.com/about/ai-features",
      "released": "2mo ago",
      "task_url": "https://theresanaiforthat.com/task/writing/",
      "price_display": "Free + from $21/mo"
    },
    {
      "url": "https://theresanaiforthat.com/ai/markdown-writer/",
      "icon": "https://media.theresanaiforthat.com/icons/markdown-writer.png?height=207",
      "name": "Markdown Writer",
      "slug": "markdown-writer",
      "task": "Writing",
      "price": 8,
      "saves": 7,
      "views": 462,
      "rating": 5,
      "country": "United States",
      "tagline": "Markdown, written and rendered side by side.",
      "tool_id": "380757",
      "website": "https://markdownwriter.com/",
      "released": "3mo ago",
      "task_url": "https://theresanaiforthat.com/task/writing/",
      "price_display": "From $8/mo"
    }
  ],
  "pagination": {
    "next": "https://theresanaiforthat.com/task/writing/page/2/",
    "page": 1,
    "per_page": 24,
    "total_pages": 6,
    "total_results": 153
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Tools of the page: name, slug, tool_id, url, website, tagline, icon, task, task_url, country, released, price_display, price, views, saves and rating. A value t |
| `results[].url` | string |  |
| `results[].icon` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].task` | string |  |
| `results[].price` | integer |  |
| `results[].saves` | integer |  |
| `results[].views` | integer |  |
| `results[].rating` | integer |  |
| `results[].country` | string |  |
| `results[].tagline` | string |  |
| `results[].tool_id` | string |  |
| `results[].website` | string |  |
| `results[].released` | string |  |
| `results[].task_url` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## There's An AI For That Tool API

Get one AI tool from the There's An AI For That directory: pricing, rating, features and website, from its name or URL, to compare tools.

`GET | POST https://api.piloterr.com/v2/taaft/tool` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Tool slug, tool name or tool page URL (the /ai/ address on theresanaiforthat.com). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/taaft/tool",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://theresanaiforthat.com/ai/chatgpt/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ThereSAnAiForThatTool = {
  url?: string;
  icon?: string;
  name?: string;
  slug?: string;
  price?: number;
  saves?: number;
  tasks?: {
    url?: string;
    name?: string;
  }[];
  views?: number;
  rating?: number;
  company?: string;
  country?: string;
  tagline?: string;
  version?: string;
  website?: string;
  features?: string[];
  modalities?: string[];
  company_url?: string;
  description?: string;
  date_created?: string;
  review_count?: number;
  date_modified?: string;
  price_display?: string;
  pricing_model?: string;
  billing_frequency?: string;
};

const params = new URLSearchParams({
  "query": "https://theresanaiforthat.com/ai/chatgpt/",
});

const response = await fetch(`https://api.piloterr.com/v2/taaft/tool?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ThereSAnAiForThatTool;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/taaft/tool
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://theresanaiforthat.com/ai/chatgpt/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://theresanaiforthat.com/ai/chatgpt/",
  "icon": "https://media.theresanaiforthat.com/icons/chatgpt.svg?width=100",
  "name": "ChatGPT",
  "slug": "chatgpt",
  "price": 8,
  "saves": 1446,
  "tasks": [
    {
      "url": "https://theresanaiforthat.com/task/chatgpt/",
      "name": "ChatGPT"
    }
  ],
  "views": 622481,
  "rating": 4.1,
  "company": "OpenAI",
  "country": "United States",
  "tagline": "Ask anything, create anything, and move from idea to action.",
  "version": "GPT 6.3 Astra",
  "website": "https://chatgpt.com/",
  "features": [
    "Agents",
    "API"
  ],
  "modalities": [
    "Image to Video",
    "Image to Image"
  ],
  "company_url": "https://theresanaiforthat.com/company/openai/",
  "description": "ChatGPT is OpenAI’s conversational AI that uses advanced language models to generate human-like responses across text, code, and other co…",
  "date_created": "2022-11-30T00:00:00+00:00",
  "review_count": 438,
  "date_modified": "2026-12-09T18:24:56+00:00",
  "price_display": "$8/month",
  "pricing_model": "Freemium",
  "billing_frequency": "Monthly"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the tool page on There's An AI For That. |
| `icon` | string | URL of the tool icon. |
| `name` | string | Name of the AI tool. |
| `slug` | string | Identifier of the tool in its page URL. |
| `price` | integer | Amount read from the paid price label. |
| `saves` | integer | Number of users who saved the tool. |
| `tasks[]` | object[] | Tasks the tool is listed under, each with name and url. |
| `tasks[].url` | string |  |
| `tasks[].name` | string |  |
| `views` | integer | View counter shown on the tool page. |
| `rating` | number | Average user rating. |
| `company` | string | Company that publishes the tool. |
| `country` | string | Country of the publisher. |
| `tagline` | string | One-line pitch of the tool. |
| `version` | string | Current version label of the tool. |
| `website` | string | Official website of the tool, without tracking parameters. |
| `features` | string[] | Feature tags, for example Agents or API. |
| `modalities` | string[] | Input and output types, for example Image to Video. |
| `company_url` | string | URL of the company page in the directory. |
| `description` | string | Full overview text of the tool. |
| `date_created` | string | Date the tool page was created, ISO 8601. |
| `review_count` | integer | Number of ratings behind the average. |
| `date_modified` | string | Date the tool page was last changed, ISO 8601. |
| `price_display` | string | Paid price label as shown, for example $8/month. |
| `pricing_model` | string | Pricing model, for example Freemium. |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Search | Tool |
|---|---|---|
| cURL (Bash) | [`search`](examples/curl/search.sh) | [`tool`](examples/curl/tool.sh) |
| PHP | [`search`](examples/php/search.php) | [`tool`](examples/php/tool.php) |
| C# | [`search`](examples/csharp/Search.cs) | [`tool`](examples/csharp/Tool.cs) |
| Go | [`search`](examples/go/search.go) | [`tool`](examples/go/tool.go) |
| Java | [`search`](examples/java/SearchExample.java) | [`tool`](examples/java/ToolExample.java) |
| Ruby | [`search`](examples/ruby/search.rb) | [`tool`](examples/ruby/tool.rb) |
| Node.js | [`search`](examples/nodejs/search.mjs) | [`tool`](examples/nodejs/tool.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — There's An AI For That plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape There's An AI For That?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/taaft/search` **100**, `/v2/taaft/tool` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper) for plans.

### What data does the There's An AI For That API return?

Each endpoint returns structured JSON: **There's An AI For That Search** — `results[]`, `results[].url`, `results[].icon`, `results[].name`, `results[].slug`, `results[].task`; **There's An AI For That Tool** — `url`, `icon`, `name`, `slug`, `price`, `saves`.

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

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Indie Hackers Scraper API](https://github.com/piloterr/indiehackers-scraper)
- [Launching Next Scraper API](https://github.com/piloterr/launchingnext-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=taaft-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=taaft-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=taaft-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>There's An AI For That is a trademark of its respective owner. This repository is not affiliated with or endorsed by There's An AI For That. Examples are released under the MIT license.</sub>
