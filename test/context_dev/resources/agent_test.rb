# frozen_string_literal: true

require_relative "../test_helper"

class ContextDev::Test::Resources::AgentTest < ContextDev::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @context_dev.agent.create(task: "Find Series A fintech startups founded in 2025.")

    assert_pattern do
      response => ContextDev::Models::AgentCreateResponse
    end

    assert_pattern do
      response => {
        id: String,
        completed_at: Time | nil,
        created_at: Time,
        effort: ContextDev::Models::AgentCreateResponse::Effort,
        failure: ContextDev::Models::AgentCreateResponse::Failure | nil,
        output: ContextDev::Models::AgentCreateResponse::Output,
        progress: ContextDev::Models::AgentCreateResponse::Progress,
        request_id: String,
        status: ContextDev::Models::AgentCreateResponse::Status,
        tags: ^(ContextDev::Internal::Type::ArrayOf[String]),
        task: String,
        usage: ContextDev::Models::AgentCreateResponse::Usage,
        follow_up: ContextDev::Models::AgentCreateResponse::FollowUp | nil,
        incomplete_reason: ContextDev::Models::AgentCreateResponse::IncompleteReason | nil,
        input_count: Integer | nil,
        key_metadata: ContextDev::Models::AgentCreateResponse::KeyMetadata | nil,
        webhook_secret: String | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @context_dev.agent.retrieve("agent_4c9a2e7b5d1f4a8e9c3b7d2f6a1e8c4b")

    assert_pattern do
      response => ContextDev::Models::AgentRetrieveResponse
    end

    assert_pattern do
      response => {
        id: String,
        completed_at: Time | nil,
        created_at: Time,
        effort: ContextDev::Models::AgentRetrieveResponse::Effort,
        failure: ContextDev::Models::AgentRetrieveResponse::Failure | nil,
        output: ContextDev::Models::AgentRetrieveResponse::Output,
        progress: ContextDev::Models::AgentRetrieveResponse::Progress,
        request_id: String,
        status: ContextDev::Models::AgentRetrieveResponse::Status,
        tags: ^(ContextDev::Internal::Type::ArrayOf[String]),
        task: String,
        usage: ContextDev::Models::AgentRetrieveResponse::Usage,
        follow_up: ContextDev::Models::AgentRetrieveResponse::FollowUp | nil,
        incomplete_reason: ContextDev::Models::AgentRetrieveResponse::IncompleteReason | nil,
        input_count: Integer | nil,
        inputs: ^(ContextDev::Internal::Type::ArrayOf[union: ContextDev::Models::AgentRetrieveResponse::Input]) | nil,
        key_metadata: ContextDev::Models::AgentRetrieveResponse::KeyMetadata | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @context_dev.agent.list

    assert_pattern do
      response => ContextDev::Models::AgentListResponse
    end

    assert_pattern do
      response => {
        data: ^(ContextDev::Internal::Type::ArrayOf[ContextDev::Models::AgentListResponse::Data]),
        has_more: ContextDev::Internal::Type::Boolean,
        next_cursor: String | nil,
        request_id: String,
        key_metadata: ContextDev::Models::AgentListResponse::KeyMetadata | nil
      }
    end
  end

  def test_cancel
    skip("Mock server tests are disabled")

    response = @context_dev.agent.cancel("agent_4c9a2e7b5d1f4a8e9c3b7d2f6a1e8c4b")

    assert_pattern do
      response => ContextDev::Models::AgentCancelResponse
    end

    assert_pattern do
      response => {
        id: String,
        completed_at: Time | nil,
        created_at: Time,
        effort: ContextDev::Models::AgentCancelResponse::Effort,
        failure: ContextDev::Models::AgentCancelResponse::Failure | nil,
        output: ContextDev::Models::AgentCancelResponse::Output,
        progress: ContextDev::Models::AgentCancelResponse::Progress,
        request_id: String,
        status: ContextDev::Models::AgentCancelResponse::Status,
        tags: ^(ContextDev::Internal::Type::ArrayOf[String]),
        task: String,
        usage: ContextDev::Models::AgentCancelResponse::Usage,
        follow_up: ContextDev::Models::AgentCancelResponse::FollowUp | nil,
        incomplete_reason: ContextDev::Models::AgentCancelResponse::IncompleteReason | nil,
        input_count: Integer | nil,
        key_metadata: ContextDev::Models::AgentCancelResponse::KeyMetadata | nil
      }
    end
  end

  def test_events
    skip("Mock server tests are disabled")

    response = @context_dev.agent.events("agent_4c9a2e7b5d1f4a8e9c3b7d2f6a1e8c4b")

    assert_pattern do
      response => ContextDev::Models::AgentEventsResponse
    end

    assert_pattern do
      response => {
        data: ^(ContextDev::Internal::Type::ArrayOf[union: ContextDev::AgentEvent]),
        has_more: ContextDev::Internal::Type::Boolean,
        next_cursor: String | nil,
        request_id: String,
        key_metadata: ContextDev::Models::AgentEventsResponse::KeyMetadata | nil
      }
    end
  end

  def test_preview_required_params
    skip("Mock server tests are disabled")

    response = @context_dev.agent.preview(task: "Find Series A fintech startups founded in 2025.")

    assert_pattern do
      response => ContextDev::Models::AgentPreviewResponse
    end

    assert_pattern do
      response => {
        credit_ceiling: Integer,
        output: ContextDev::Models::AgentPreviewResponse::Output,
        planned_results: Integer,
        request_id: String,
        follow_up: ContextDev::Models::AgentPreviewResponse::FollowUp | nil,
        key_metadata: ContextDev::Models::AgentPreviewResponse::KeyMetadata | nil
      }
    end
  end
end
