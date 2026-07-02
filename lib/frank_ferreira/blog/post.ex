defmodule FrankFerreira.Blog.Post do
  @words_per_minute 200

  @enforce_keys [
    :id,
    :author,
    :title,
    :body,
    :description,
    :tags,
    :created_at,
    :updated_at,
    :published,
    :twitter,
    :language,
    :read_minutes,
    :cover_image
  ]
  defstruct [
    :id,
    :author,
    :title,
    :body,
    :description,
    :tags,
    :created_at,
    :updated_at,
    :published,
    :twitter,
    :language,
    :read_minutes,
    :cover_image
  ]

  def build(filename, attrs, body) do
    body = highlight_code(body)
    body = decorate_code_blocks(body, filename)
    {:ok, document} = Floki.parse_document(body)

    word_count = Floki.text(document) |> String.split(" ") |> Enum.count()
    read_minutes = ceil(word_count / @words_per_minute)

    cover_image =
      case Floki.find(document, "img") do
        [{_, attrs, _} | _] -> List.keyfind(attrs, "src", 0, {"src", nil}) |> elem(1)
        _ -> nil
      end

    [year, month_day_id] = filename |> Path.rootname() |> Path.split() |> Enum.take(-2)
    [month, day, id] = String.split(month_day_id, "-", parts: 3)
    created_at = Date.from_iso8601!("#{year}-#{month}-#{day}")

    {id, language} =
      cond do
        String.ends_with?(id, "-en_US") ->
          id = String.replace(id, "-en_US", "")
          {id, "en"}

        true ->
          {id, "br"}
      end

    struct!(
      __MODULE__,
      [
        id: id,
        created_at: created_at,
        body: body,
        language: language,
        read_minutes: read_minutes,
        cover_image: cover_image
      ] ++
        Map.to_list(attrs)
    )
  end

  # Syntax highlighting for published posts. NimblePublisher's built-in makeup
  # highlighter only matches a bare `<pre><code class="elixir">` and only knows
  # Elixir/Erlang, while our Markdown post-processor rewrites code blocks to
  # `<pre id=… phx-update="ignore"><code class="…language-X">` and the posts
  # compare many languages (Python, JS, Ruby, Go, bash). So we highlight every
  # block here with MDEx (autumnus), which supports them all, and inject the
  # coloured spans back into the existing <code>, keeping the copy button and ids.
  @code_block_regex ~r{(<code[^>]*\bclass="[^"]*language-(\w+)[^"]*"[^>]*>)(.*?)(</code>)}s
  @skip_highlight ~w(plain text mermaid)
  @highlight_theme "gruvbox_light"

  defp highlight_code(body) do
    Regex.replace(@code_block_regex, body, fn full, open_tag, lang, code, close_tag ->
      with false <- lang in @skip_highlight,
           spans when is_binary(spans) <- highlight_inner(code, lang) do
        open_tag <> spans <> close_tag
      else
        _ -> full
      end
    end)
  end

  defp highlight_inner(escaped_code, lang) do
    code = escaped_code |> HtmlEntities.decode() |> String.trim_trailing()
    fenced = "```" <> lang <> "\n" <> code <> "\n```"

    html =
      case MDEx.to_html(fenced, features: [syntax_highlight_theme: @highlight_theme]) do
        {:ok, html} -> html
        html when is_binary(html) -> html
        _ -> ""
      end

    case Regex.run(~r{<code[^>]*>(.*)</code>}s, html) do
      [_, inner] -> inner
      _ -> nil
    end
  rescue
    _ -> nil
  end

  # Decorate each code block at build time, driven off the post's own Markdown:
  #
  #   * a "view source" (</>) link to that same file on GitHub, at the exact lines
  #     the snippet lives on (e.g. `…/05-29-…md?plain=1#L248-L257`), for real
  #     languages only — shell/plain/output blocks are commands or output, not source;
  #   * the language logo (Devicon SVG) in the bottom-right corner, for any block
  #     whose language we have an icon for.
  #
  # Nothing is written into the Markdown itself.
  @source_repo "https://github.com/franknfjr/frank_ferreira"
  @source_branch "main"
  @non_source_langs ~w(bash sh shell zsh fish console shell-session shellsession
                       plain plaintext text txt output log diff mermaid
                       powershell pwsh ps1 bat cmd)

  # Fenced-code language (or common alias) => Devicon file in priv/static/images/devicon.
  @logo_langs %{
    "elixir" => "elixir",
    "ex" => "elixir",
    "exs" => "elixir",
    "erlang" => "erlang",
    "erl" => "erlang",
    "python" => "python",
    "py" => "python",
    "javascript" => "javascript",
    "js" => "javascript",
    "jsx" => "javascript",
    "typescript" => "typescript",
    "ts" => "typescript",
    "tsx" => "typescript",
    "ruby" => "ruby",
    "rb" => "ruby",
    "go" => "go",
    "golang" => "go",
    "rust" => "rust",
    "rs" => "rust",
    "bash" => "bash",
    "sh" => "bash",
    "shell" => "bash",
    "zsh" => "bash",
    "console" => "bash",
    "powershell" => "powershell",
    "pwsh" => "powershell",
    "ps1" => "powershell",
    "html" => "html5",
    "html5" => "html5",
    "css" => "css3",
    "css3" => "css3",
    "elm" => "elm",
    "php" => "php",
    "sql" => "postgresql",
    "postgres" => "postgresql",
    "postgresql" => "postgresql",
    "c" => "c",
    "cpp" => "cplusplus",
    "cplusplus" => "cplusplus",
    "java" => "java",
    "kotlin" => "kotlin",
    "kt" => "kotlin",
    "swift" => "swift"
  }

  defp decorate_code_blocks(body, filename) do
    with {:ok, raw} <- File.read(filename),
         rel when is_binary(rel) <- repo_relative_path(filename) do
      blocks = source_code_blocks(raw)
      parts = Regex.split(~r/(?=<pre\b)/, body, trim: false)

      {out, _} =
        Enum.map_reduce(parts, blocks, fn part, remaining ->
          if String.starts_with?(part, "<pre") do
            case remaining do
              [block | rest] -> {decorate_pre(part, block, rel), rest}
              [] -> {part, []}
            end
          else
            {part, remaining}
          end
        end)

      Enum.join(out)
    else
      _ -> body
    end
  end

  # The i-th <pre> in the HTML matches the i-th fenced block in the source, so we
  # only splice the source's line numbers in; the block's language is confirmed
  # against the <pre>'s own <code class="language-…"> before adding the link.
  defp decorate_pre(part, %{lang: lang, first: first, last: last}, rel) do
    pre_lang = pre_language(part)

    part
    |> maybe_source_link(pre_lang, lang, first, last, rel)
    |> maybe_lang_logo(pre_lang)
  end

  defp maybe_source_link(part, pre_lang, block_lang, first, last, rel) do
    cond do
      is_nil(pre_lang) ->
        part

      pre_lang in @non_source_langs ->
        part

      is_binary(block_lang) and String.downcase(block_lang) != pre_lang ->
        part

      true ->
        Regex.replace(~r/^<pre\b/, part, ~s(<pre data-source="#{source_url(rel, first, last)}"),
          global: false
        )
    end
  end

  defp maybe_lang_logo(part, pre_lang) do
    case pre_lang && Map.get(@logo_langs, pre_lang) do
      file when is_binary(file) ->
        img =
          ~s(<img class="ff-lang-logo" src="/images/devicon/#{file}.svg" alt="" aria-hidden="true" />)

        String.replace(part, "</pre>", img <> "</pre>", global: false)

      _ ->
        part
    end
  end

  defp pre_language(part) do
    case Regex.run(~r/<code[^>]*class="[^"]*language-([\w-]+)/, part) do
      [_, lang] -> String.downcase(lang)
      _ -> nil
    end
  end

  defp source_url(rel, first, last) do
    anchor = if first >= last, do: "#L#{first}", else: "#L#{first}-L#{last}"
    "#{@source_repo}/blob/#{@source_branch}/#{rel}?plain=1#{anchor}"
  end

  defp repo_relative_path(filename) do
    case String.split(filename, "/priv/posts/", parts: 2) do
      [_, tail] -> "priv/posts/" <> tail
      _ -> nil
    end
  end

  # Scan the raw Markdown for fenced code blocks, in order, returning the content
  # line range (between the fences) and the language of each. Line numbers are
  # 1-based over the whole file (frontmatter included), matching GitHub's view.
  defp source_code_blocks(raw) do
    raw
    |> String.split("\n")
    |> Enum.with_index(1)
    |> Enum.reduce({[], nil}, fn {line, n}, {acc, open} ->
      cond do
        is_nil(open) ->
          case Regex.run(~r/^\s*```+\s*([\w-]+)?/, line) do
            [_, lang] -> {acc, {lang, n}}
            [_] -> {acc, {nil, n}}
            _ -> {acc, open}
          end

        Regex.match?(~r/^\s*```+\s*$/, line) ->
          {lang, start} = open
          {[%{lang: lang, first: start + 1, last: n - 1} | acc], nil}

        true ->
          {acc, open}
      end
    end)
    |> elem(0)
    |> Enum.reverse()
  end
end
