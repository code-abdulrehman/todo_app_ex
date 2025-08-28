defmodule TodoAppWeb.LinkLive.Show do
  use TodoAppWeb, :live_view

  alias TodoApp.Links

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@link.name}
        <:subtitle>Link Details</:subtitle>
        <:actions>
          <.button navigate={~p"/links"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/links/#{@link}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit link
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@link.name}</:item>
        <:item title="Original URL">
          <.link href={@link.org_url} target="_blank" class="text-blue-600 hover:text-blue-800 underline">
            <%= @link.org_url %>
          </.link>
        </:item>
        <:item title="Short URL">
          <.link href={"/lk/#{@link.short_url}"} target="_blank" class="text-primary hover:text-primary/80 hover:underline font-mono text-lg">
            <%= TodoAppWeb.LinkLive.Index.domain_url() %>/lk/<%= @link.short_url %>
          </.link>
        </:item>
        <:item title="Created">{Calendar.strftime(@link.inserted_at, "%B %d, %Y at %I:%M %p")}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Link")
     |> assign(:link, Links.get_link!(id))}
  end
end
