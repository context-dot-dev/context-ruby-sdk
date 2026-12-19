# [![Context.dev Ruby SDK](https://raw.githubusercontent.com/context-dot-dev/context-ruby-sdk/main/docs/assets/context-dev-ruby-sdk.png)](https://www.context.dev/)

<p>
  <a href="https://link.context.dev/xgh"><picture>
    <source media="(max-width: 500px)" srcset="https://shieldcn.dev/badge/Follow_us_on_X-000000.svg?size=xs&amp;fontSize=9.25&amp;font=roboto&amp;padX=3&amp;iconSize=9&amp;gap=2&amp;logoColor=fff&amp;logo=x">
    <img alt="Follow us on X" src="https://shieldcn.dev/badge/Follow_us_on_X-000000.svg?size=xs&amp;logoColor=fff&amp;logo=x">
  </picture></a>
  <a href="https://link.context.dev/linkedingh"><picture>
    <source media="(max-width: 500px)" srcset="https://shieldcn.dev/badge/Follow_us_on_LinkedIn-0A66C2.svg?size=xs&amp;fontSize=9.25&amp;font=roboto&amp;padX=3&amp;iconSize=9&amp;gap=2&amp;logoColor=fff&amp;logo=ri:FaLinkedin">
    <img alt="Follow us on LinkedIn" src="https://shieldcn.dev/badge/Follow_us_on_LinkedIn-0A66C2.svg?size=xs&amp;logoColor=fff&amp;logo=ri:FaLinkedin">
  </picture></a>
  <a href="https://link.context.dev/contextgh"><picture>
    <source media="(max-width: 500px)" srcset="https://shieldcn.dev/badge/Go_to_Context.dev-2563EB.svg?size=xs&amp;fontSize=9.25&amp;font=roboto&amp;padX=3&amp;iconSize=9&amp;gap=2&amp;logoColor=fff&amp;logo=data:image/svg%2Bxml;base64%2CPHN2ZyB2aWV3Qm94PSIwIDAgNzcyLjMyIDUzMS4yIj48cGF0aCBmaWxsLXJ1bGU9ImV2ZW5vZGQiIGQ9Ik0yODcuNTYsMEg3NDUuMjZBMjcuMDYsMjcuMDYsMCwwLDEsNzcyLjMyLDI3LjA2VjQ4NC43N0EyNy4wNiwyNy4wNiwwLDAsMSw3NDUuMjYsNTExLjgzSDI4NC41MUEyNC4wMSwyNC4wMSwwLDAsMSwyNjAuNSw0ODcuODJWMjcuMDZBMjcuMDYsMjcuMDYsMCwwLDEsMjg3LjU2LDBaTTI2MC41LDM1OC4yOGExNTMuNTUsMTUzLjU1LDAsMSwwLDMwNy4xLDBhMTUzLjU1LDE1My41NSwwLDEsMCwtMzA3LjEsMFoiLz48Y2lyY2xlIGN4PSIxNTMuNTUiIGN5PSIzNzcuNjQiIHI9IjE1My41NSIvPjwvc3ZnPg%3D%3D">
    <img alt="Go to Context.dev" src="https://shieldcn.dev/badge/Go_to_Context.dev-2563EB.svg?size=xs&amp;logoColor=fff&amp;logo=data:image/svg%2Bxml;base64%2CPHN2ZyB2aWV3Qm94PSIwIDAgNzcyLjMyIDUzMS4yIj48cGF0aCBmaWxsLXJ1bGU9ImV2ZW5vZGQiIGQ9Ik0yODcuNTYsMEg3NDUuMjZBMjcuMDYsMjcuMDYsMCwwLDEsNzcyLjMyLDI3LjA2VjQ4NC43N0EyNy4wNiwyNy4wNiwwLDAsMSw3NDUuMjYsNTExLjgzSDI4NC41MUEyNC4wMSwyNC4wMSwwLDAsMSwyNjAuNSw0ODcuODJWMjcuMDZBMjcuMDYsMjcuMDYsMCwwLDEsMjg3LjU2LDBaTTI2MC41LDM1OC4yOGExNTMuNTUsMTUzLjU1LDAsMSwwLDMwNy4xLDBhMTUzLjU1LDE1My41NSwwLDEsMCwtMzA3LjEsMFoiLz48Y2lyY2xlIGN4PSIxNTMuNTUiIGN5PSIzNzcuNjQiIHI9IjE1My41NSIvPjwvc3ZnPg%3D%3D">
  </picture></a>
</p>

Context.dev lets AI agents search the live web, read pages as Markdown, and get answers with sources. Every web page scrape includes JavaScript rendering, stealth mode, and automatic proxy selection at no extra charge. Context.dev reports a [99.96% scrape success rate](https://www.context.dev/).

This is the official Ruby SDK. Use it to scrape a single page, map a site, look up brand assets, monitor changes, or crawl and scrape pages in batches.

## Installation

With Ruby 3.2 or later, run this command in your project directory.

```sh
gem install context.dev
```

For Rails and other Bundler projects, use `bundle add context.dev` to add the gem to your Gemfile.

## Usage

You can try Scrape and Search without an API key. These requests are free and rate limited. For the other examples, [get an API key](https://www.context.dev/dashboard/api-keys) and set `CONTEXT_DEV_API_KEY` on your server. The SDK reads it automatically.

Save any example as `example.rb` and run `ruby example.rb`. In a Bundler project, run `bundle exec ruby example.rb`. The examples load `cgi/core` for Ruby 4 compatibility.

### Scrape

[Read a page](https://docs.context.dev/api-reference/web-scraping/scrape) as Markdown. Replace `https://example.com` with the URL you want to read.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
page = client.web.scrape(url: "https://example.com", formats: {markdown: true})

raise page.markdown.message unless page.markdown.success
puts page.markdown.data
```

`page.url` is the final URL after redirects. Each requested format has its own `success` flag. If `page.is_partial` is true, check each format’s `error_code` and `message` before using its data.

Reuse a `ContextDev::Client` across threads so requests share a connection pool. In a prefork server, create a client in each worker after the fork. Time spent waiting for a connection counts toward the request timeout.

<details>
<summary>Typed parameters, response objects, and error handling</summary>

The gem includes Sorbet RBI files. Use symbol keys in ordinary hashes, or construct typed parameters for editor and Sorbet checks. SDK enum constants are Ruby symbols at runtime.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new(timeout: 120, max_retries: 2)
formats = ContextDev::WebScrapeParams::Formats.new(markdown: true)

begin
  page = client.web.scrape(
    url: "https://example.com",
    formats: formats,
    request_options: {timeout: 30, max_retries: 0}
  )
  raise page.markdown.message unless page.markdown.success
  puts page.markdown.data
rescue ContextDev::Errors::APIStatusError => error
  warn "HTTP #{error.status}"
  raise
rescue ContextDev::Errors::APIConnectionError => error
  warn error.message
  raise
end
```

Timeouts use seconds. The defaults are 120 seconds and two retries for transient failures. Here `request_options` overrides both for one call. Rescue `ContextDev::Errors::RateLimitError` before `APIStatusError` to handle HTTP 429 separately.

Use `page[:url]` or `page.url` to read fields, `page.deep_to_h` for nested hashes, and `page.to_json` for JSON.

</details>

### Search

[Search the web](https://docs.context.dev/api-reference/web-scraping/search) for up to three pages on MDN. Without a key, you can request up to 10 web results.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
search = client.search(
  query: "MDN AbortController",
  index: {id: "web", include_domains: ["developer.mozilla.org"]},
  limit: 3
)

search.results.each { |result| puts "#{result.title} — #{result.url}" }
```

Results are ranked by relevance. To verify a claim, pass the result’s `url` to [Scrape](#scrape) and read the supporting passage.

### Map

[Discover URLs](https://docs.context.dev/api-reference/web-scraping/map) on one domain. Use `max_links` to limit the number of links returned.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
site = client.web.map_urls(domain: "docs.context.dev", max_links: 10)
warn "The map is incomplete." if site.partial
site.urls.each { |link| puts "#{link.url} — #{link.title}" }
```

Page titles can be missing. To read selected URLs, pass them to [Batch scrape](#batch-scrape).

### Answer

[Research a question](https://docs.context.dev/api-reference/web-extraction/answers) across sources. Give `json_format` an example of the output you want.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
answer = client.web.answers(
  task: "Which Ruby versions does the Context.dev SDK support? Use docs.context.dev.",
  json_format: {minimum_ruby_version: ""},
  mode: "fast"
)

warn "The answer is incomplete." if answer.partial
p answer.json_content, answer.sources
```

Missing values can be `nil`. Check the listed sources before citing a specific claim.

### Brand

[Look up a company](https://docs.context.dev/api-reference/brand-intelligence/brand) by domain to get its name, logos, and colors.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
result = client.brand.lookup(body: {type: "by_domain", domain: "stripe.com"})
warn "Some brand fields may be missing." if result.partial
p result.brand.name, result.brand.logos, result.brand.colors
```

For a company name, use `client.brand.lookup(body: {type: "by_name", name: "Stripe"})`.

### Monitor

[Watch a page](https://docs.context.dev/api-reference/monitors/create) for changes. **Running this example starts a recurring daily check that can consume credits.** The first run records a baseline.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
monitor = client.monitors.create(
  name: "Context.dev pricing",
  target: {type: "page", url: "https://www.context.dev/pricing"},
  schedule: {type: "interval", frequency: 1, unit: "days"}
)
puts monitor.id, monitor.status
```

Save `monitor.id`. Read changes with `client.monitors.list_changes(monitor.id)` or pause checks with `client.monitors.update(monitor.id, status: "paused")`.

### Batch crawl

Use `maxUrls` and `maxDepth` inside `controls` to match the API field names. Start with one URL and [follow links in the background](https://docs.context.dev/api-reference/batches/submit). This example fetches up to five pages, at most one link away from the starting page.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
batch = client.batch.submit(
  input: {
    mode: "crawl",
    data: {
      source: {
        type: "start_url",
        url: "https://docs.context.dev",
        controls: {maxUrls: 5, maxDepth: 1}
      },
      formats: {markdown: true}
    }
  }
)
puts batch.id, batch.status
```

`maxUrls` sets the page budget. Context.dev reserves credits for that many pages and refunds unused credits. Save `batch.id` to [check progress and read results](https://docs.context.dev/batches/results.md#check-status).

### Batch scrape

[Queue a list of known URLs](https://docs.context.dev/api-reference/batches/submit). The batch processes only the pages you supply.

```ruby
require "context_dev"
require "cgi/core"

client = ContextDev::Client.new
batch = client.batch.submit(
  input: {
    mode: "scrape",
    data: {
      urls: [{url: "https://example.com"}, {url: "https://example.org"}],
      formats: {markdown: true}
    }
  }
)
puts batch.id, batch.status
```

For either batch mode, check `client.batch.retrieve(batch.id)`. When `status` is `completed`, call `client.batch.get_results(batch.id)`. Read `data` for individual results and pass `next_cursor` as `cursor` to fetch the next page.

---

[MIT License](https://github.com/context-dot-dev/context-ruby-sdk/blob/main/LICENSE)
