# frozen_string_literal: true

module Apologist
  module Channels
    class Client
      # @param client [Apologist::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns the status of the Chatwoot channel. Used as a lightweight health/verification endpoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.get_chatwoot_channel_status(id: "id")
      #
      # @return [Apologist::Channels::Types::GetChatwootChannelStatusResponse]
      def get_chatwoot_channel_status(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/chatwoot",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Apologist::Channels::Types::GetChatwootChannelStatusResponse.load(response.body)
        else
          error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Receives Chatwoot Agent Bot webhook events for the channel. Chatwoot owns the messaging inbox (Facebook, website
      # widget, and others). This Agent replies through the Chatwoot API and maps native bot handoff to conversation
      # pause/resume. Requests are verified via the `X-Chatwoot-Signature` HMAC-SHA256 header using the configured
      # webhook secret unless an `api_key` is present and no secret is set. The route acknowledges immediately (Chatwoot
      # times out in about 5 seconds) and processes events asynchronously.
      #
      # @param request_options [Hash]
      # @param params [Apologist::Channels::Types::ChatwootWebhookPayload]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :channel_id
      # @option params [String, nil] :chatwoot_signature
      # @option params [String, nil] :chatwoot_timestamp
      #
      # @example
      #   client.channels.receive_chatwoot_webhook(
      #     channel_id: "91",
      #     chatwoot_signature: "sha256=2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824",
      #     chatwoot_timestamp: "1710000000",
      #     event: "message_created",
      #     id: 9001,
      #     content: "Hello from Messenger",
      #     message_type: "incoming",
      #     private: false,
      #     account: {
      #       id: 7
      #     },
      #     sender: {
      #       id: 55,
      #       name: "Pat",
      #       type: "contact"
      #     },
      #     conversation: {
      #       id: 42,
      #       status: "pending",
      #       account: {
      #         id: 7
      #       },
      #       meta: {
      #         assignee_type: "AgentBot",
      #         sender: {
      #           id: 55,
      #           name: "Pat"
      #         }
      #       }
      #     }
      #   )
      #
      # @return [untyped]
      def receive_chatwoot_webhook(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request_data = Apologist::Channels::Types::ChatwootWebhookPayload.new(params).to_h
        non_body_param_names = %w[channelId X-Chatwoot-Signature X-Chatwoot-Timestamp]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["X-Chatwoot-Signature"] = params[:chatwoot_signature] if params[:chatwoot_signature]
        headers["X-Chatwoot-Timestamp"] = params[:chatwoot_timestamp] if params[:chatwoot_timestamp]

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:channel_id].to_s)}/chatwoot",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns the status of the Manychat channel. Used as a lightweight health/verification endpoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.get_manychat_channel_status(id: "id")
      #
      # @return [Apologist::Channels::Types::GetManychatChannelStatusResponse]
      def get_manychat_channel_status(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/manychat",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Apologist::Channels::Types::GetManychatChannelStatusResponse.load(response.body)
        else
          error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Receives a Manychat External Request for the channel. Manychat owns the contact on Instagram, Messenger,
      # WhatsApp, or Telegram. This Agent replies with Manychat sendContent. Requests are verified with
      # `X-Manychat-Webhook-Secret` when a webhook secret is configured. Otherwise the webhook URL must include an
      # `api_key`. The route acknowledges immediately and processes the message asynchronously. Empty text is ignored.
      #
      # @param request_options [Hash]
      # @param params [Apologist::Channels::Types::ManychatWebhookPayload]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :channel_id
      # @option params [String, nil] :manychat_webhook_secret
      #
      # @example
      #   client.channels.receive_manychat_webhook(
      #     channel_id: "91",
      #     manychat_webhook_secret: "manychat-webhook-secret",
      #     subscriber_id: 123456789,
      #     last_input_text: "Hello from Manychat"
      #   )
      #
      # @return [untyped]
      def receive_manychat_webhook(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request_data = Apologist::Channels::Types::ManychatWebhookPayload.new(params).to_h
        non_body_param_names = %w[channelId X-Manychat-Webhook-Secret]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["X-Manychat-Webhook-Secret"] = params[:manychat_webhook_secret] if params[:manychat_webhook_secret]

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:channel_id].to_s)}/manychat",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns the status of the Discord channel. Used as a lightweight health/verification endpoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.get_discord_channel_status(id: "id")
      #
      # @return [Apologist::Channels::Types::GetDiscordChannelStatusResponse]
      def get_discord_channel_status(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/discord",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Apologist::Channels::Types::GetDiscordChannelStatusResponse.load(response.body)
        else
          error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Receives Discord interaction callbacks for the channel. Requests are verified via Ed25519 signature headers;
      # unsigned or invalid requests are rejected. Payload shape is defined by Discord.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String] :signature_ed25519
      # @option params [String] :signature_timestamp
      #
      # @example
      #   client.channels.receive_discord_interaction(
      #     id: "id",
      #     signature_ed25519: "x-signature-ed25519",
      #     signature_timestamp: "x-signature-timestamp",
      #     body: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [untyped]
      def receive_discord_interaction(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["x-signature-ed25519"] = params[:signature_ed25519] if params[:signature_ed25519]
        headers["x-signature-timestamp"] = params[:signature_timestamp] if params[:signature_timestamp]

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/discord",
          headers: headers,
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns the status of the LINE channel. Used as a lightweight health/verification endpoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.get_line_channel_status(id: "id")
      #
      # @return [Apologist::Channels::Types::GetLineChannelStatusResponse]
      def get_line_channel_status(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/line",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Apologist::Channels::Types::GetLineChannelStatusResponse.load(response.body)
        else
          error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Receives LINE Messaging API webhook events for the channel. Requests are verified via the `x-line-signature`
      # HMAC-SHA256 (Base64) header using the channel secret unless an `api_key` is present. Payload shape is defined by
      # LINE. The route acknowledges quickly and processes text `message` and `follow` events asynchronously.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :line_signature
      #
      # @example
      #   client.channels.receive_line_webhook(
      #     id: "id",
      #     body: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [untyped]
      def receive_line_webhook(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["x-line-signature"] = params[:line_signature] if params[:line_signature]

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/line",
          headers: headers,
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Handles the Meta webhook verification handshake, echoing `hub.challenge` when `hub.verify_token` matches the
      # channel's configured token.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [Apologist::Channels::Types::VerifyFacebookWebhookRequestHubMode] :hub_mode
      # @option params [String] :hub_verify_token
      # @option params [String, nil] :hub_challenge
      #
      # @example
      #   client.channels.verify_facebook_webhook(
      #     id: "id",
      #     hub_mode: "subscribe",
      #     hub_verify_token: "hub.verify_token"
      #   )
      #
      # @return [String]
      def verify_facebook_webhook(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["hub.mode"] = params[:hub_mode] if params.key?(:hub_mode)
        query_params["hub.verify_token"] = params[:hub_verify_token] if params.key?(:hub_verify_token)
        query_params["hub.challenge"] = params[:hub_challenge] if params.key?(:hub_challenge)

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/facebook",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Receives Facebook/Messenger (and Instagram-style) message events for the channel. Payload shape is defined by
      # Meta.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.receive_facebook_message(
      #     id: "id",
      #     body: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [untyped]
      def receive_facebook_message(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id]
        body_params = params.except(*path_param_names)

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/facebook",
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Returns a static HTML privacy policy page for the Instagram integration.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.get_instagram_privacy_policy(id: "id")
      #
      # @return [String]
      def get_instagram_privacy_policy(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/instagram/privacy",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Receives Telegram bot update events for the channel. Non-message updates are acknowledged and ignored. Payload
      # shape is defined by Telegram.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.receive_telegram_update(
      #     id: "id",
      #     body: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [untyped]
      def receive_telegram_update(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id]
        body_params = params.except(*path_param_names)

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/telegram",
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Receives inbound Twilio messages for the channel as form-encoded data. Payload fields are defined by Twilio.
      #
      # @param request_options [Hash]
      # @param params [Apologist::Channels::Types::ReceiveTwilioMessageRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      #
      # @example
      #   client.channels.receive_twilio_message(id: "id")
      #
      # @return [untyped]
      def receive_twilio_message(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        request_data = Apologist::Channels::Types::ReceiveTwilioMessageRequest.new(params).to_h
        non_body_param_names = %w[id]
        body = request_data.except(*non_body_param_names)

        request = Apologist::Internal::UrlEncoded::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/twilio",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Handles the Meta WhatsApp Cloud API webhook verification handshake. Requires an `api_key` query parameter or
      # `x-api-key` header, then echoes `hub.challenge` when `hub.verify_token` matches the channel's configured token.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [Apologist::Channels::Types::VerifyWhatsAppWebhookRequestHubMode] :hub_mode
      # @option params [String] :hub_verify_token
      # @option params [String, nil] :hub_challenge
      #
      # @example
      #   client.channels.verify_whats_app_webhook(
      #     id: "id",
      #     hub_mode: "subscribe",
      #     hub_verify_token: "hub.verify_token"
      #   )
      #
      # @return [String]
      def verify_whats_app_webhook(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["hub.mode"] = params[:hub_mode] if params.key?(:hub_mode)
        query_params["hub.verify_token"] = params[:hub_verify_token] if params.key?(:hub_verify_token)
        query_params["hub.challenge"] = params[:hub_challenge] if params.key?(:hub_challenge)

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/whatsapp",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end

      # Receives WhatsApp Cloud API message events for the channel. Payload shape is defined by Meta. An `api_key` query
      # parameter or `x-api-key` header is required. Signature verification via `x-hub-signature-256` is also required
      # when the channel has an App Secret configured.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :id
      # @option params [String, nil] :hub_signature256
      #
      # @example
      #   client.channels.receive_whats_app_message(
      #     id: "id",
      #     body: {
      #       key: "value"
      #     }
      #   )
      #
      # @return [untyped]
      def receive_whats_app_message(request_options: {}, **params)
        params = Apologist::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["x-hub-signature-256"] = params[:hub_signature256] if params[:hub_signature256]

        request = Apologist::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "channels/#{URI.encode_uri_component(params[:id].to_s)}/whatsapp",
          headers: headers,
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Apologist::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = Apologist::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code)
      end
    end
  end
end
