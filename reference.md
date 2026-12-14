# Reference
## Chat
<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">list_chat_completions</a>() -> Apologist::Chat::Types::ListChatCompletionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of chat completions (prompts) for the agent, with applied tags expanded as { id, name } and share metadata.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.list_chat_completions(traceparent: "00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**agent_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**channel_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**bible_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cached:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**client:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**config_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**conversation_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**device_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**flagged:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**favorited:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**language:** `String` — A 2-letter code, a 3-letter code, or a locale. Matched as the stored tag.
    
</dd>
</dl>

<dl>
<dd>

**liked:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**session_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**traceparent:** `String` — W3C Trace Context parent. When present, the Agent continues this trace for the request. Applies to all `/api/v1` endpoints.
    
</dd>
</dl>

<dl>
<dd>

**tracestate:** `String` — Optional W3C tracestate associated with traceparent.
    
</dd>
</dl>

<dl>
<dd>

**baggage:** `String` — Optional W3C baggage. Prompt text is never copied onto spans.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">create_chat_completion</a>(request) -> Apologist::Types::ChatCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a chat completion using the agent's configured model. Supports both streaming and non-streaming responses.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.create_chat_completion(traceparent: "00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**traceparent:** `String` — W3C Trace Context parent. When present, the Agent continues this trace for the request. Applies to all `/api/v1` endpoints.
    
</dd>
</dl>

<dl>
<dd>

**tracestate:** `String` — Optional W3C tracestate associated with traceparent.
    
</dd>
</dl>

<dl>
<dd>

**baggage:** `String` — Optional W3C baggage. Prompt text is never copied onto spans.
    
</dd>
</dl>

<dl>
<dd>

**audio:** `Internal::Types::Hash[String, Object]` 
    
</dd>
</dl>

<dl>
<dd>

**frequency_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**logit_bias:** `Internal::Types::Hash[String, Object]` 
    
</dd>
</dl>

<dl>
<dd>

**logprobs:** `Apologist::Chat::Types::ChatCompletionRequestLogprobs` 
    
</dd>
</dl>

<dl>
<dd>

**top_logprobs:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**max_completion_tokens:** `Integer` — Output-token cap for this request. An API key may set this above the agent's Max Output Tokens. The value cannot exceed the model's maximum. Requests without an API key keep the agent's Max Output Tokens.
    
</dd>
</dl>

<dl>
<dd>

**max_tokens:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**num_sources:** `Integer` — Retrieval-source cap for this request. Replaces the responder's Max Sources. 0 includes no sources, including sources carried forward from earlier turns. Omit this field to keep the responder setting.
    
</dd>
</dl>

<dl>
<dd>

**messages:** `Internal::Types::Array[Apologist::Types::ChatMessage]` — Chat messages in OpenAI format. Required when `prompt` is omitted.
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Apologist::Chat::Types::ChatCompletionRequestMetadata` 
    
</dd>
</dl>

<dl>
<dd>

**modalities:** `Internal::Types::Array[Object]` 
    
</dd>
</dl>

<dl>
<dd>

**model:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**n:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**parallel_tool_calls:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**prediction:** `Internal::Types::Hash[String, Object]` 
    
</dd>
</dl>

<dl>
<dd>

**presence_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `String` — User text to complete. Required when `messages` is omitted.
    
</dd>
</dl>

<dl>
<dd>

**reasoning_effort:** `Apologist::Chat::Types::ChatCompletionRequestReasoningEffort` 
    
</dd>
</dl>

<dl>
<dd>

**verbosity:** `Apologist::Chat::Types::ChatCompletionRequestVerbosity` 
    
</dd>
</dl>

<dl>
<dd>

**response_format:** `Apologist::Chat::Types::ChatCompletionRequestResponseFormat` 
    
</dd>
</dl>

<dl>
<dd>

**seed:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**service_tier:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**stop:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**store:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**stream:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**stream_options:** `Internal::Types::Hash[String, Object]` 
    
</dd>
</dl>

<dl>
<dd>

**temperature:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**top_p:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**tools:** `Internal::Types::Array[Object]` — OpenAI-compatible function tool definitions. Passed through to the model as declaration-only tools (the client executes them and returns role=tool messages).
    
</dd>
</dl>

<dl>
<dd>

**tool_choice:** `Apologist::Chat::Types::ChatCompletionRequestToolChoice` 
    
</dd>
</dl>

<dl>
<dd>

**user:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">like_completion</a>(id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the like status of a specific chat completion
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.like_completion(
  id: "id",
  liked: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**liked:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">flag_completion</a>(id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the flagged status of a specific chat completion
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.flag_completion(
  id: "id",
  flagged: true
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**flagged:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">feedback_completion</a>(id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds user feedback to a specific chat completion
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.feedback_completion(
  id: "id",
  feedback: "feedback"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**feedback:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">share_completion</a>(id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a share record for a specific chat completion
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.share_completion(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**conversation_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**session_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">scrub_completion</a>(id:) -> Apologist::Chat::Types::ScrubCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replaces this chat completion's message-adjacent text with a placeholder. Conversation rows, identifiers, likes, flags, and analytics identity stay in place. Repeat calls finish leftover rows.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.scrub_completion(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The numeric id or UUID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">anonymize_completion</a>(id:) -> Apologist::Chat::Types::AnonymizeCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Redacts detected personal data in this chat completion's message-adjacent text with regex, then an optional hosted redaction service when the Agent has that option on. Conversation rows, identifiers, likes, flags, and analytics identity stay in place. Repeat calls finish leftover rows and skip text that is already redacted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.anonymize_completion(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The numeric id or UUID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.chat.<a href="/lib/Apologist/chat/client.rb">get_chat_completion</a>(id:) -> Apologist::Chat::Types::GetChatCompletionResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single chat completion (prompt) by numeric id or UUID, including applied tags, guardrail/cta metadata, share metadata, and automation results.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.chat.get_chat_completion(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The numeric id or UUID of the chat completion
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Chat::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Corpus
<details><summary><code>client.corpus.<a href="/lib/Apologist/corpus/client.rb">search_corpus</a>(request) -> Apologist::Corpus::Types::SearchCorpusResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Performs a semantic search across the agent's corpus of knowledge
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.corpus.search_corpus(query: "query")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**query:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**filters:** `Apologist::Corpus::Types::CorpusSearchRequestFilters` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Corpus::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.corpus.<a href="/lib/Apologist/corpus/client.rb">log_corpus_view</a>(model:, id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Records that a user viewed a specific corpus item
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.corpus.log_corpus_view(
  model: "model",
  id: "id",
  prompt_id: "prompt_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**model:** `String` — Listing model. One of collection, contributor, organization, or source.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The ID of the corpus item
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Corpus::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.corpus.<a href="/lib/Apologist/corpus/client.rb">log_corpus_impression</a>(model:, id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Records that a corpus item was shown to a user
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.corpus.log_corpus_impression(
  model: "model",
  id: "id",
  prompt_id: "prompt_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**model:** `String` — Listing model. One of collection, contributor, organization, or source.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The ID of the corpus item
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Corpus::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.corpus.<a href="/lib/Apologist/corpus/client.rb">log_corpus_referral_redirect</a>(model:, id:) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Records a referral for a corpus item and, when a `url` is supplied, issues a 302 redirect to it. Without a `url`, responds with a success message. Requires either the search API entitlement or a signed `browser_key` cookie.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.corpus.log_corpus_referral_redirect(
  model: "model",
  id: "id",
  prompt_id: "prompt_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**model:** `String` — Listing model. One of collection, contributor, organization, or source.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The numeric ID of the corpus item
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `String` — URL-encoded destination to redirect to after logging the referral.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Corpus::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.corpus.<a href="/lib/Apologist/corpus/client.rb">log_corpus_referral</a>(model:, id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Records that a user was referred to a corpus item
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.corpus.log_corpus_referral(
  model: "model",
  id: "id",
  prompt_id: "prompt_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**model:** `String` — Listing model. One of collection, contributor, organization, or source.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` — The ID of the corpus item
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Corpus::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Evaluators
<details><summary><code>client.evaluators.<a href="/lib/Apologist/evaluators/client.rb">list_evaluations</a>(id:) -> Apologist::Evaluators::Types::ListEvaluationsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of evaluations for the evaluator, scoped to the requesting agent.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.evaluators.list_evaluations(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID or key of the evaluator
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**min_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_duration:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_duration:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_score:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_score:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**passed:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**benchmark:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**benchmark_run_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**benchmark_question_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Evaluators::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.evaluators.<a href="/lib/Apologist/evaluators/client.rb">evaluate_content</a>(id:, request) -> Apologist::Evaluators::Types::EvaluateContentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Runs an evaluation on the provided content using the specified evaluator
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.evaluators.evaluate_content(
  id: "id",
  content: "content"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID or key of the evaluator
    
</dd>
</dl>

<dl>
<dd>

**frequency_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**confidence_threshold:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**content:** `Apologist::Evaluators::Types::EvaluatorRequestContent` — Text to evaluate, an array of strings, or chat messages.
    
</dd>
</dl>

<dl>
<dd>

**model:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**presence_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**reasoning_effort:** `Apologist::Evaluators::Types::EvaluatorRequestReasoningEffort` 
    
</dd>
</dl>

<dl>
<dd>

**verbosity:** `Apologist::Evaluators::Types::EvaluatorRequestVerbosity` 
    
</dd>
</dl>

<dl>
<dd>

**temperature:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**top_p:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**variables:** `Internal::Types::Hash[String, String]` — Flat string key/value pairs substituted into `{key}` placeholders in the evaluator prompt. Reserved keys (`options`, `option_descriptions`, `criteria`) cannot be overridden. Not persisted; omitted from the response.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Evaluators::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.evaluators.<a href="/lib/Apologist/evaluators/client.rb">get_evaluation</a>(id:, evaluation_id:) -> Apologist::Evaluators::Types::GetEvaluationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single evaluation for the evaluator, scoped to the requesting agent.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.evaluators.get_evaluation(
  id: "id",
  evaluation_id: "evaluationId"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The id or key of the evaluator
    
</dd>
</dl>

<dl>
<dd>

**evaluation_id:** `String` — The id or UUID of the evaluation
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Evaluators::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## CTAs
<details><summary><code>client.ct_as.<a href="/lib/Apologist/ct_as/client.rb">match_ctas</a>(request) -> Apologist::CtAs::Types::MatchCtasResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Finds matching CTAs based on conversation context, user, session, device, or messages
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.ct_as.match_ctas
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**conversation:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**client:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**device:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**language:** `Apologist::CtAs::Types::CtaMatchRequestLanguage` — Language code, `auto` to detect from the prompt, or a language id. A numeric string is a code.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**messages:** `Internal::Types::Array[Apologist::Types::ChatMessage]` — Chat messages in OpenAI format.
    
</dd>
</dl>

<dl>
<dd>

**session:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**user:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**variables:** `Internal::Types::Hash[String, String]` — Flat string key/value pairs substituted into `{key}` placeholders in evaluator prompts run during CTA matching. Not persisted.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::CtAs::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ct_as.<a href="/lib/Apologist/ct_as/client.rb">log_cta_click</a>(id:, request) -> Apologist::Types::SuccessResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Records that a user clicked on a specific CTA
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.ct_as.log_cta_click(
  id: "id",
  prompt_id: "prompt_id"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The ID of the CTA
    
</dd>
</dl>

<dl>
<dd>

**prompt_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::CtAs::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users
<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">list_users</a>() -> Apologist::Users::Types::ListUsersResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of users for the agent's team, with applied tags expanded as { id, name } and the persisted responder id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.list_users
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**external_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**tags:** `String` — Comma-separated tag ids.
    
</dd>
</dl>

<dl>
<dd>

**responder_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">list_user_flags</a>() -> Apologist::Users::Types::ListUserFlagsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of user flag definitions for the agent's team (all columns from user_flags), ordered by id ascending.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.list_user_flags
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">get_user</a>(user_id:) -> Apologist::Users::Types::GetUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single user by external id or internal id, with expanded tags and the persisted responder for the agent.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_user(user_id: "user_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_id:** `String` — The user's external id or internal id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">update_user</a>(user_id:, request) -> Apologist::Users::Types::UpdateUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a user's external_id and/or tags and upserts the persisted responder for the agent. Only provided fields are changed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update_user(user_id: "user_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_id:** `String` — The user's external id or internal id
    
</dd>
</dl>

<dl>
<dd>

**external_id:** `String` — Your external identifier for the user.
    
</dd>
</dl>

<dl>
<dd>

**tags:** `Internal::Types::Array[Apologist::Users::Types::UserUpdateRequestTagsItem]` — Applied tags as a mix of existing tag ids and/or default-language tag names. Unknown ids or names are rejected. Tags are mirror-owned and never created here.
    
</dd>
</dl>

<dl>
<dd>

**responder_id:** `Integer` — Responder to persist for this user on the requesting agent. Must be active on the agent.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">scrub_user</a>(user_id:) -> Apologist::Users::Types::ScrubUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replaces this user's message-adjacent text with a placeholder. Conversation rows, identifiers, flags, and analytics identity stay in place. Repeat calls finish leftover rows.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.scrub_user(user_id: "user_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_id:** `String` — The user's external id or internal id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/Apologist/users/client.rb">anonymize_user</a>(user_id:) -> Apologist::Users::Types::AnonymizeUserResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Redacts detected personal data in this user's message-adjacent text with regex, then an optional hosted redaction service when the Agent has that option on. Conversation rows, identifiers, flags, and analytics identity stay in place. Repeat calls finish leftover rows and skip text that is already redacted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.anonymize_user(user_id: "user_id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_id:** `String` — The user's external id or internal id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Benchmarks
<details><summary><code>client.benchmarks.<a href="/lib/Apologist/benchmarks/client.rb">list_benchmark_runs</a>(id:) -> Apologist::Benchmarks::Types::ListBenchmarkRunsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of runs for a benchmark, scoped to the requesting agent. Each run carries nested evaluators, questions, and a flat evaluations array.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.benchmarks.list_benchmark_runs(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The id or key of the benchmark
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**min_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_timestamp:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_duration:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_duration:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_score:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_score:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**passed:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_responses:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_responses:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Benchmarks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.benchmarks.<a href="/lib/Apologist/benchmarks/client.rb">run_benchmark</a>(id:, request) -> Internal::Types::Hash[String, Object]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Executes a benchmark run and returns the aggregated result with nested evaluators, questions, and a flat evaluations array. A run that cannot finish inside one request returns 202 with `completed_at` null and continues in the background. Poll Get a benchmark run until `completed_at` is set.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.benchmarks.run_benchmark(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The id or key of the benchmark
    
</dd>
</dl>

<dl>
<dd>

**content:** `Apologist::Benchmarks::Types::BenchmarkRunRequestContent` — Content to evaluate. Required when `source_id` is supplied.
    
</dd>
</dl>

<dl>
<dd>

**completion_id:** `String` — Completion UUID whose stored response should be evaluated.
    
</dd>
</dl>

<dl>
<dd>

**source_id:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**model:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**num_responses:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**use_question_variants:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**reasoning_effort:** `Apologist::Benchmarks::Types::BenchmarkRunRequestReasoningEffort` 
    
</dd>
</dl>

<dl>
<dd>

**verbosity:** `Apologist::Benchmarks::Types::BenchmarkRunRequestVerbosity` 
    
</dd>
</dl>

<dl>
<dd>

**score_threshold:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**value_threshold:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**temperature:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**top_p:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**frequency_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**presence_penalty:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Benchmarks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.benchmarks.<a href="/lib/Apologist/benchmarks/client.rb">get_benchmark_run</a>(id:, run_id:) -> Apologist::Benchmarks::Types::GetBenchmarkRunResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single benchmark run by id or UUID, scoped to the requesting agent, including nested evaluators, questions, and evaluations.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.benchmarks.get_benchmark_run(
  id: "id",
  run_id: "runId"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The id or key of the benchmark
    
</dd>
</dl>

<dl>
<dd>

**run_id:** `String` — The id or UUID of the run
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Benchmarks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Agent
<details><summary><code>client.agent.<a href="/lib/Apologist/agent/client.rb">pause_agent</a>() -> Apologist::Agent::Types::PauseAgentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Pauses the agent globally and fans out pause transition messages to open conversations. Requires an API key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.agent.pause_agent
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Apologist::Agent::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agent.<a href="/lib/Apologist/agent/client.rb">resume_agent</a>() -> Apologist::Agent::Types::ResumeAgentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Resumes the agent globally and fans out resume transition messages to open conversations. Requires an API key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.agent.resume_agent
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Apologist::Agent::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Conversations
<details><summary><code>client.conversations.<a href="/lib/Apologist/conversations/client.rb">list_conversations</a>() -> Apologist::Conversations::Types::ListConversationsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a paginated list of conversations for the requesting agent, newest first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.conversations.list_conversations
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**page:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**per_page:** `Integer` — Results per page (clamped to 100).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Conversations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversations.<a href="/lib/Apologist/conversations/client.rb">get_conversation</a>(id:) -> Apologist::Conversations::Types::GetConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single conversation by internal UUID or team-scoped external id.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.conversations.get_conversation(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The conversation UUID or team-scoped external id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Conversations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversations.<a href="/lib/Apologist/conversations/client.rb">pause_conversation</a>(id:) -> Apologist::Conversations::Types::PauseConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Pauses the agent on a conversation identified by internal UUID or team-scoped external id. Requires an API key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.conversations.pause_conversation(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The conversation UUID or team-scoped external id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Conversations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversations.<a href="/lib/Apologist/conversations/client.rb">resume_conversation</a>(id:) -> Apologist::Conversations::Types::ResumeConversationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Resumes the agent on a conversation identified by internal UUID or team-scoped external id. Requires an API key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.conversations.resume_conversation(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The conversation UUID or team-scoped external id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Conversations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Channels
<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">get_chatwoot_channel_status</a>(id:) -> Apologist::Channels::Types::GetChatwootChannelStatusResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the status of the Chatwoot channel. Used as a lightweight health/verification endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.get_chatwoot_channel_status(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_chatwoot_webhook</a>(channel_id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives Chatwoot Agent Bot webhook events for the channel. Chatwoot owns the messaging inbox (Facebook, website widget, and others). This Agent replies through the Chatwoot API and maps native bot handoff to conversation pause/resume. Requests are verified via the `X-Chatwoot-Signature` HMAC-SHA256 header using the configured webhook secret unless an `api_key` is present and no secret is set. The route acknowledges immediately (Chatwoot times out in about 5 seconds) and processes events asynchronously.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_chatwoot_webhook(
  channel_id: "91",
  chatwoot_signature: "sha256=2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824",
  chatwoot_timestamp: "1710000000",
  event: "message_created",
  id: 9001,
  content: "Hello from Messenger",
  message_type: "incoming",
  private: false,
  account: {
    id: 7
  },
  sender: {
    id: 55,
    name: "Pat",
    type: "contact"
  },
  conversation: {
    id: 42,
    status: "pending",
    account: {
      id: 7
    },
    meta: {
      assignee_type: "AgentBot",
      sender: {
        id: 55,
        name: "Pat"
      }
    }
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**channel_id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**chatwoot_signature:** `String` — `sha256=` plus hex HMAC-SHA256 of `{timestamp}.{rawBody}` keyed with the Agent Bot webhook secret. Required when the webhook URL does not include an api_key, and whenever a webhook secret is configured.
    
</dd>
</dl>

<dl>
<dd>

**chatwoot_timestamp:** `String` — Unix timestamp used in the HMAC payload.
    
</dd>
</dl>

<dl>
<dd>

**event:** `String` — Chatwoot event name. Incoming visitor messages use `message_created`. Staff takeover and assignment use conversation events such as `conversation_opened`, `conversation_status_changed`, and `conversation_updated`.
    
</dd>
</dl>

<dl>
<dd>

**id:** `Integer` — Message id on `message_*` events. Conversation display id on `conversation_*` events.
    
</dd>
</dl>

<dl>
<dd>

**content:** `String` — Message text. Present on message events. Empty or private notes are ignored.
    
</dd>
</dl>

<dl>
<dd>

**message_type:** `String` — Incoming visitor messages are `incoming` (or `0`). Staff replies are `outgoing` (or `1`).
    
</dd>
</dl>

<dl>
<dd>

**private:** `Internal::Types::Boolean` — When true, the Agent ignores the message (Chatwoot private note).
    
</dd>
</dl>

<dl>
<dd>

**account:** `Apologist::Channels::Types::ChatwootWebhookPayloadAccount` 
    
</dd>
</dl>

<dl>
<dd>

**sender:** `Apologist::Channels::Types::ChatwootWebhookPayloadSender` — Present on message events.
    
</dd>
</dl>

<dl>
<dd>

**conversation:** `Apologist::Channels::Types::ChatwootWebhookPayloadConversation` — Nested on message events. Conversation events send `id`, `status`, and `meta` at the top level instead.
    
</dd>
</dl>

<dl>
<dd>

**status:** `String` — Top-level conversation status on conversation events.
    
</dd>
</dl>

<dl>
<dd>

**meta:** `Apologist::Types::ChatwootConversationMeta` — Top-level conversation meta on conversation events.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">get_manychat_channel_status</a>(id:) -> Apologist::Channels::Types::GetManychatChannelStatusResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the status of the Manychat channel. Used as a lightweight health/verification endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.get_manychat_channel_status(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_manychat_webhook</a>(channel_id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives a Manychat External Request for the channel. Manychat owns the contact on Instagram, Messenger, WhatsApp, or Telegram. This Agent replies with Manychat sendContent. Requests are verified with `X-Manychat-Webhook-Secret` when a webhook secret is configured. Otherwise the webhook URL must include an `api_key`. The route acknowledges immediately and processes the message asynchronously. Empty text is ignored.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_manychat_webhook(
  channel_id: "91",
  manychat_webhook_secret: "manychat-webhook-secret",
  subscriber_id: 123456789,
  last_input_text: "Hello from Manychat"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**channel_id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**manychat_webhook_secret:** `String` — Shared secret from the channel's Webhook Secret field. Required whenever that field is set, including when the URL already has an api_key.
    
</dd>
</dl>

<dl>
<dd>

**subscriber_id:** `Apologist::Channels::Types::ManychatWebhookPayloadSubscriberID` — Manychat subscriber id. The Agent stores this as the contact.
    
</dd>
</dl>

<dl>
<dd>

**last_input_text:** `String` — The contact's latest message. Empty text is ignored.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">get_discord_channel_status</a>(id:) -> Apologist::Channels::Types::GetDiscordChannelStatusResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the status of the Discord channel. Used as a lightweight health/verification endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.get_discord_channel_status(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_discord_interaction</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives Discord interaction callbacks for the channel. Requests are verified via Ed25519 signature headers; unsigned or invalid requests are rejected. Payload shape is defined by Discord.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_discord_interaction(
  id: "id",
  signature_ed25519: "x-signature-ed25519",
  signature_timestamp: "x-signature-timestamp",
  body: {
    key: "value"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**signature_ed25519:** `String` — Discord request signature (hex).
    
</dd>
</dl>

<dl>
<dd>

**signature_timestamp:** `String` — Discord request timestamp.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Hash[String, Object]` — Discord interaction payload.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">get_line_channel_status</a>(id:) -> Apologist::Channels::Types::GetLineChannelStatusResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the status of the LINE channel. Used as a lightweight health/verification endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.get_line_channel_status(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_line_webhook</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives LINE Messaging API webhook events for the channel. Requests are verified via the `x-line-signature` HMAC-SHA256 (Base64) header using the channel secret unless an `api_key` is present. Payload shape is defined by LINE. The route acknowledges quickly and processes text `message` and `follow` events asynchronously.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_line_webhook(
  id: "id",
  body: {
    key: "value"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**line_signature:** `String` — Base64-encoded HMAC-SHA256 of the raw body keyed with the LINE channel secret. Required when the webhook URL does not include an api_key.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Hash[String, Object]` — LINE webhook payload (`destination` + `events`).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">verify_facebook_webhook</a>(id:) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Handles the Meta webhook verification handshake, echoing `hub.challenge` when `hub.verify_token` matches the channel's configured token.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.verify_facebook_webhook(
  id: "id",
  hub_mode: "subscribe",
  hub_verify_token: "hub.verify_token"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**hub_mode:** `Apologist::Channels::Types::VerifyFacebookWebhookRequestHubMode` 
    
</dd>
</dl>

<dl>
<dd>

**hub_verify_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**hub_challenge:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_facebook_message</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives Facebook/Messenger (and Instagram-style) message events for the channel. Payload shape is defined by Meta.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_facebook_message(
  id: "id",
  body: {
    key: "value"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Hash[String, Object]` — Meta webhook payload.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">get_instagram_privacy_policy</a>(id:) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a static HTML privacy policy page for the Instagram integration.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.get_instagram_privacy_policy(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_telegram_update</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives Telegram bot update events for the channel. Non-message updates are acknowledged and ignored. Payload shape is defined by Telegram.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_telegram_update(
  id: "id",
  body: {
    key: "value"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Hash[String, Object]` — Telegram update payload.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_twilio_message</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives inbound Twilio messages for the channel as form-encoded data. Payload fields are defined by Twilio.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_twilio_message(id: "id")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**from:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**body:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">verify_whats_app_webhook</a>(id:) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Handles the Meta WhatsApp Cloud API webhook verification handshake. Requires an `api_key` query parameter or `x-api-key` header, then echoes `hub.challenge` when `hub.verify_token` matches the channel's configured token.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.verify_whats_app_webhook(
  id: "id",
  hub_mode: "subscribe",
  hub_verify_token: "hub.verify_token"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**hub_mode:** `Apologist::Channels::Types::VerifyWhatsAppWebhookRequestHubMode` 
    
</dd>
</dl>

<dl>
<dd>

**hub_verify_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**hub_challenge:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.channels.<a href="/lib/Apologist/channels/client.rb">receive_whats_app_message</a>(id:, request) -> </code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Receives WhatsApp Cloud API message events for the channel. Payload shape is defined by Meta. An `api_key` query parameter or `x-api-key` header is required. Signature verification via `x-hub-signature-256` is also required when the channel has an App Secret configured.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.channels.receive_whats_app_message(
  id: "id",
  body: {
    key: "value"
  }
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The channel id
    
</dd>
</dl>

<dl>
<dd>

**hub_signature256:** `String` — Meta `sha256=<hex>` HMAC of the raw body keyed with the WhatsApp App Secret. Required when the channel has an App Secret configured.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Hash[String, Object]` — WhatsApp Cloud API webhook payload (`entry` + `changes`).
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Channels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Shares
<details><summary><code>client.shares.<a href="/lib/Apologist/shares/client.rb">get_shared_messages</a>(token:) -> Apologist::Shares::Types::GetSharedMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Public, unauthenticated read of the messages behind a share token. The token is the bearer capability and enforces tenant isolation against the host agent. An empty or invalid token yields an empty messages array.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.shares.get_shared_messages(token: "token")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**token:** `String` — The share token
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Apologist::Shares::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

