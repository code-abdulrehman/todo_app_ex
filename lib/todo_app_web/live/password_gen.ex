defmodule TodoAppWeb.PasswordGen do
  use TodoAppWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Password Generator")
     |> assign(:password, nil)
     |> assign(:form, to_form(%{"length" => "12", "complexity" => "2"}))}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <h1>Password Generator</h1>

      <.form for={@form} phx-submit="generate">
        <.input field={@form[:length]} label="Password length" type="number" placeholder="Length" />
        <.input field={@form[:complexity]} label="Password complexity" type="number" min="1" max="3" placeholder="Complexity (1-3)" />
        <.button type="submit">Generate</.button>
      </.form>

      <%= if @password do %>
        <div class="mt-4 p-2 border rounded flex flex-col">
          <strong>Generated Password:</strong>
          <br>
          <span><%= @password %></span>
        </div>
      <% end %>
    </Layouts.app>
    """
  end

  @impl true
  def handle_event("generate", %{"length" => length, "complexity" => complexity}, socket) do
    length = String.to_integer(length)
    complexity = String.to_integer(complexity)

    password = generate_password(length, complexity)

    {:noreply, assign(socket, password: password)}
  end

  defp generate_password(length, complexity) do
    # Basic complexity: 1 = letters, 2 = letters + numbers, 3 = letters + numbers + symbols
    letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    numbers = "0123456789"
    symbols = "!@#$%^&*()-_=+[]{}"

    charset =
      case complexity do
        1 -> letters
        2 -> letters <> numbers
        3 -> letters <> numbers <> symbols
        _ -> letters
      end

    charset
    |> String.split("", trim: true)
    |> Enum.take_random(length)
    |> Enum.join()
  end
end
