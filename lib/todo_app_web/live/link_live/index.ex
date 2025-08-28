defmodule TodoAppWeb.LinkLive.Index do
  use TodoAppWeb, :live_view

  alias TodoApp.Links

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Link Shortener
        <:subtitle>Manage your shortened links</:subtitle>
        <:actions>
          <.button variant="primary" navigate={~p"/links/new"}>
            <.icon name="hero-plus" /> New Link
          </.button>
        </:actions>
      </.header>

      <.table
        id="links"
        rows={@streams.links}
        row_click={fn {_id, link} -> JS.navigate(~p"/links/#{link}") end}
      >
        <:col :let={{_id, link}} label="Name">{link.name}</:col>
        <:col :let={{_id, link}} label="Original URL">
          <.link href={link.org_url} target="_blank" class="text-blue-600 hover:text-blue-800 underline text-ellipsis overflow-hidden">
            <%= String.slice(link.org_url, 0, 50) %><%= if String.length(link.org_url) > 50, do: "...", else: "" %>
          </.link>
        </:col>
        <:col :let={{_id, link}} label="Short URL">
          <.link href={"/lk/#{link.short_url}"} target="_blank" class="text-primary hover:text-primary/80 hover:underline font-mono">
            <%= domain_url() %>/lk/<%= link.short_url %>
          </.link>
        </:col>
        <:action :let={{_id, link}}>
          <div class="sr-only">
            <.link navigate={~p"/links/#{link}"}>Show</.link>
          </div>
          <.link navigate={~p"/links/#{link}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, link}}>
          <.link
            phx-click={JS.push("delete", value: %{id: link.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Link Shortener")
     |> stream(:links, Links.list_links())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    link = Links.get_link!(id)
    {:ok, _} = Links.delete_link(link)

    {:noreply, stream_delete(socket, :links, link)}
  end

  def domain_url do
    Application.get_env(:todo_app, :domain_url) ||
      (case Application.get_env(:todo_app, TodoAppWeb.Endpoint)[:url] do
        %{host: host, port: port, scheme: scheme} ->
          port_part = if port in [80, 443], do: "", else: ":#{port}"
          "#{scheme}://#{host}#{port_part}"
        %{host: host} ->
          "https://#{host}"
        _ ->
          "http://localhost:4000"
      end)
  end
end
