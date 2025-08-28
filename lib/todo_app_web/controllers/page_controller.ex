defmodule TodoAppWeb.PageController do
  use TodoAppWeb, :controller

  alias TodoApp.Links

  def home(conn, _params) do
    render(conn, :home)
  end

  def redirect_short_url(conn, %{"short_url" => short_url}) do
    # Clean the short_url parameter
    short_url = String.trim(short_url)

    case Links.get_link_by_short_url!(short_url) do
      nil ->
        conn
        |> put_flash(:error, "Short link '/lk/#{short_url}' not found")
        |> redirect(to: "/")

      link ->
        # Log the redirect for debugging
        IO.puts("Redirecting /lk/#{short_url} to #{link.org_url}")

        # Ensure the URL has a protocol
        redirect_url = if String.starts_with?(link.org_url, "http") do
          link.org_url
        else
          "https://#{link.org_url}"
        end

        redirect(conn, external: redirect_url)
    end
  end
end
