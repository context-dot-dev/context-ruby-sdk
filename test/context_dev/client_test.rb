# frozen_string_literal: true

require_relative "test_helper"

class ContextDevTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def test_agent_stream_propagates_a_rate_limit_from_the_consumer
    url = "http://localhost/agent/run/events"
    request = stub_request(:get, url).to_return(
      {
        headers: {"Content-Type" => "text/event-stream"},
        body: "data: {\"id\":\"row\",\"type\":\"results.updated\"}\n\n"
      },
      {status: 204}
    )
    stub_request(:get, "http://localhost/agent/run").to_return_json(status: 429, body: {})
    client = ContextDev::Client.new(base_url: "http://localhost", api_key: "fixture", max_retries: 0)

    assert_raises(ContextDev::Errors::RateLimitError) do
      client.agent.stream("run") { client.agent.retrieve("run") }
    end
    assert_requested(request, times: 1)
  end

  def test_agent_structured_results
    client = ContextDev::Client.new(base_url: "http://localhost", api_key: "fixture")
    result = {data: {year: 2026}, sources: []}
    answer = {type: "answer", **result}
    list = {type: "list", items: [result]}
    stub_request(:get, "http://localhost/agent/run").to_return_json(
      {body: {output: answer}}, {body: {output: list}}
    )
    assert_equal({year: 2026}, client.agent.retrieve("run").output.data)
    assert_equal({year: 2026}, client.agent.retrieve("run").output.items.first.data)
  end

  def test_agent_stream
    url = "http://localhost/agent/run/events"
    headers = {"Content-Type" => "text/event-stream"}
    stub_request(:get, url).to_return(
      headers: headers,
      body: "data: {\"id\":\"queued\",\"type\":\"run.queued\"}\n\n: keep-alive\n\ndata: {"
    )
    stub_request(:get, url).with(headers: {"Last-Event-ID" => "queued"}).to_return(
      headers: headers, body: "data: {\"id\":\"end\",\"type\":\"run.finished\"}\n\n"
    )
    client = ContextDev::Client.new(base_url: "http://localhost", api_key: "fixture")
    assert_equal(%w[queued end], client.agent.stream("run").take(3).map(&:id))
  end

  def before_all
    super
    WebMock.enable!
  end

  def setup
    super
    Thread.current.thread_variable_set(:mock_sleep, [])
  end

  def teardown
    Thread.current.thread_variable_set(:mock_sleep, nil)
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_client_default_request_default_retry_attempts
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end

    assert_requested(:any, /./, times: 3)
  end

  def test_client_given_request_default_retry_attempts
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 3)

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_default_request_given_retry_attempts
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com", request_options: {max_retries: 3})
    end

    assert_requested(:any, /./, times: 4)
  end

  def test_client_given_request_given_retry_attempts
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 3)

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com", request_options: {max_retries: 4})
    end

    assert_requested(:any, /./, times: 5)
  end

  def test_client_retry_after_seconds
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 500,
      headers: {"retry-after" => "1.3"},
      body: {}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 1)

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_client_retry_after_date
    time_now = Time.now

    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 500,
      headers: {"retry-after" => (time_now + 10).httpdate},
      body: {}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 1)

    Thread.current.thread_variable_set(:time_now, time_now)
    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end
    Thread.current.thread_variable_set(:time_now, nil)

    assert_requested(:any, /./, times: 2)
    assert_in_delta(10, Thread.current.thread_variable_get(:mock_sleep).last, 1.0)
  end

  def test_client_retry_after_ms
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 500,
      headers: {"retry-after-ms" => "1300"},
      body: {}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key", max_retries: 1)

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end

    assert_requested(:any, /./, times: 2)
    assert_equal(1.3, Thread.current.thread_variable_get(:mock_sleep).last)
  end

  def test_retry_count_header
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(url: "https://example.com")
    end

    3.times do
      assert_requested(:any, /./, headers: {"x-stainless-retry-count" => _1})
    end
  end

  def test_omit_retry_count_header
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(
        url: "https://example.com",
        request_options: {extra_headers: {"x-stainless-retry-count" => nil}}
      )
    end

    assert_requested(:any, /./, times: 3) do
      refute_includes(_1.headers.keys.map(&:downcase), "x-stainless-retry-count")
    end
  end

  def test_overwrite_retry_count_header
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 500, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::InternalServerError) do
      context_dev.web.scrape(
        url: "https://example.com",
        request_options: {extra_headers: {"x-stainless-retry-count" => "42"}}
      )
    end

    assert_requested(:any, /./, headers: {"x-stainless-retry-count" => "42"}, times: 3)
  end

  def test_client_redirect_307
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::APIConnectionError) do
      context_dev.web.scrape(url: "https://example.com", request_options: {extra_headers: {}})
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first

    assert_requested(:any, "http://localhost/redirected", times: ContextDev::Client::MAX_REDIRECTS) do
      assert_equal(recorded.method, _1.method)
      assert_equal(recorded.body, _1.body)
      assert_equal(
        recorded.headers.transform_keys(&:downcase)["content-type"],
        _1.headers.transform_keys(&:downcase)["content-type"]
      )
    end
  end

  def test_client_redirect_303
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 303,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:get, "http://localhost/redirected").to_return(
      status: 303,
      headers: {"location" => "/redirected"}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::APIConnectionError) do
      context_dev.web.scrape(url: "https://example.com", request_options: {extra_headers: {}})
    end

    assert_requested(:get, "http://localhost/redirected", times: ContextDev::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "content-type")
      assert_nil(_1.body)
    end
  end

  def test_client_redirect_auth_keep_same_origin
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 307,
      headers: {"location" => "/redirected"},
      body: {}
    )
    stub_request(:any, "http://localhost/redirected").to_return(
      status: 307,
      headers: {"location" => "/redirected"}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::APIConnectionError) do
      context_dev.web.scrape(
        url: "https://example.com",
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    recorded, = WebMock::RequestRegistry.instance.requested_signatures.hash.first
    auth_header = recorded.headers.transform_keys(&:downcase).fetch("authorization")

    assert_equal("Bearer xyz", auth_header)
    assert_requested(:any, "http://localhost/redirected", times: ContextDev::Client::MAX_REDIRECTS) do
      auth_header = _1.headers.transform_keys(&:downcase).fetch("authorization")
      assert_equal("Bearer xyz", auth_header)
    end
  end

  def test_client_redirect_auth_strip_cross_origin
    stub_request(:post, "http://localhost/web/scrape").to_return_json(
      status: 307,
      headers: {"location" => "https://example.com/redirected"},
      body: {}
    )
    stub_request(:any, "https://example.com/redirected").to_return(
      status: 307,
      headers: {"location" => "https://example.com/redirected"}
    )

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    assert_raises(ContextDev::Errors::APIConnectionError) do
      context_dev.web.scrape(
        url: "https://example.com",
        request_options: {extra_headers: {"authorization" => "Bearer xyz"}}
      )
    end

    assert_requested(:any, "https://example.com/redirected", times: ContextDev::Client::MAX_REDIRECTS) do
      headers = _1.headers.keys.map(&:downcase)
      refute_includes(headers, "authorization")
    end
  end

  def test_default_headers
    stub_request(:post, "http://localhost/web/scrape").to_return_json(status: 200, body: {})

    context_dev = ContextDev::Client.new(base_url: "http://localhost", api_key: "My API Key")

    context_dev.web.scrape(url: "https://example.com")

    assert_requested(:any, /./) do |req|
      headers = req.headers.transform_keys(&:downcase)
      expected = req.body.nil? ? ["accept"] : %w[accept content-type]
      headers.fetch_values(*expected).each { refute_empty(_1) }
    end
  end
end
