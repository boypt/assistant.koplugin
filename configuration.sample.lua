local CONFIGURATION = {
    -- Provider key format: {handler}_{name}. The handler (before the first
    -- "_") is one of openai, anthropic, gemini, responses; other
    -- OpenAI-compatible services use openai with their own base_url.
    -- Optional per provider: display_name, default (active when no provider
    -- is selected in settings), visible = false (hide from provider switch),
    -- additional_parameters, extra_headers (openai handler only),
    -- model_parameters (per-model replacement of additional_parameters).
    -- Providers can also be added in the plugin Settings UI.
    -- Legacy standalone keys (deepseek, ollama, ...) still resolve to a handler.
    provider_settings = {
        openai = {
            default = true,
            visible = true,
            model = "gpt-5.4-mini",
            base_url = "https://api.openai.com/v1",
            api_key = "your-openai-api-key",
        },
        openai_deepseek = {
            display_name = "DeepSeek",
            model = "deepseek-v4-flash",
            base_url = "https://api.deepseek.com/v1",
            api_key = "your-deepseek-api-key",
        },
        openai_openrouter = {
            display_name = "OpenRouter",
            model = "openrouter/free",
            base_url = "https://openrouter.ai/api/v1",
            api_key = "your-openrouter-api-key",
            model_parameters = {},
        },
        openai_grok = {
            display_name = "Grok (xAI)",
            model = "grok-4-latest",
            base_url = "https://api.x.ai/v1",
            api_key = "your-grok-api-key",
        },
        openai_perplexity = {
            display_name = "Perplexity",
            visible = false,
            model = "sonar-pro",
            base_url = "https://api.perplexity.ai",
            api_key = "pplx-your-api-key",
        },
        openai_ollama = {
            display_name = "Ollama (local)",
            visible = false,
            model = "your-preferred-model",
            base_url = "your-ollama-api-endpoint", -- e.g. "http://localhost:11434/v1"
            api_key = "ollama",
        },
        anthropic = {
            visible = true,
            model = "claude-3-5-haiku-latest",
            base_url = "https://api.anthropic.com/v1",
            api_key = "your-anthropic-api-key",
            -- additional_parameters.max_tokens is required by this API.
        },
        gemini = {
            model = "gemini-flash-latest",
            base_url = "https://generativelanguage.googleapis.com/v1beta/models/",
            api_key = "your-gemini-api-key",
        },
        responses_openai = {
            display_name = "OpenAI Responses",
            visible = false,
            model = "gpt-4o-mini",
            base_url = "https://api.openai.com/v1",
            api_key = "your-openai-api-key",
        },
    },

    -- MCP web-search servers by url; optional display_name, headers, tools.
    -- Servers can also be added in Settings -> WebSearch API.
    mcp_servers = {
    },

    features = {
        -- system_prompt = "...", -- overrides the default system prompt
        updater_disabled = false,
        update_check_url = "https://api.github.com/repos/omer-faruq/assistant.koplugin/releases/latest",
        ota_github_url = "https://codeload.github.com/omer-faruq/assistant.koplugin", -- OTA download prefix; /zip/refs/{heads|tags}/{version} is appended
        default_folder_for_logs = nil,
        max_text_length_for_analysis = 100000,
        -- Overrides for prompts in core/prompts.lua. Per prompt: text,
        -- system_prompt, user_prompt, order, show_on_main_popup,
        -- visible = false, include_book_metadata_context, use_book_tools,
        -- show_suggestions. Placeholders: {user_input}, {highlight},
        -- {title}, {author}, {language}, {progress}, {chapter},
        -- {koreader_version}.
        prompts = {
        },

        book_level_prompts = {
        },

        -- Optional overrides: recap_config {system_prompt, user_prompt},
        -- xray_config {max_book_text_calls}.
    }
}

return CONFIGURATION
