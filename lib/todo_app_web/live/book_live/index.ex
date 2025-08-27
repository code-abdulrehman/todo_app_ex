defmodule TodoAppWeb.BookLive.Index do
  use TodoAppWeb, :live_view

  alias TodoApp.Catalog
  alias Decimal

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:books, Catalog.list_books())
     |> assign(:show_modal, false)
     |> assign(:modal_mode, :new)
     |> assign(:modal_book, nil)
     |> put_flash(:info, "Books fetched")}
  end

  def handle_event("show_new_book_modal", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_modal, true)
     |> assign(:modal_mode, :new)
     |> assign(:modal_book, nil)}
  end

  def handle_event("hide_new_book_modal", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_modal, false)
     |> assign(:modal_mode, :new)
     |> assign(:modal_book, nil)}
  end

  def handle_event("create_book", %{"book" => book_params}, socket) do
    book_params =
      Map.merge(%{"sales" => "0", "reviews_count" => "0", "rating" => "0.0"}, book_params)

    IO.inspect(book_params, label: "BOOK PARAMS (with defaults)")

    case Catalog.create_book(book_params) do
      {:ok, _book} ->
        {:noreply,
         socket
         |> assign(:books, Catalog.list_books())
         |> assign(:show_modal, false)
         |> assign(:modal_mode, :new)
         |> assign(:modal_book, nil)
         |> put_flash(:info, "Book created successfully")}

      {:error, changeset} ->
        IO.inspect(changeset.errors, label: "BOOK CREATION ERRORS")
        {:noreply,
         socket
         |> put_flash(:error, "Failed to create book")}
    end
  end

  def handle_event("edit_book", %{"id" => id}, socket) do
    # Open modal in edit mode, prefill with book data
    id = String.to_integer(id)
    book = Catalog.get_book!(id)
    {:noreply,
     socket
     |> assign(:show_modal, true)
     |> assign(:modal_mode, :edit)
     |> assign(:modal_book, book)}
  end

  def handle_event("update_book", %{"book" => book_params}, socket) do
    IO.inspect(book_params, label: "BOOK PARAMS (edit)")

    id = String.to_integer(book_params["id"])
    case Catalog.get_book!(id) do
      book ->
        case Catalog.update_book(book, book_params) do
          {:ok, _book} ->
            {:noreply,
             socket
             |> assign(:books, Catalog.list_books())
             |> assign(:show_modal, false)
             |> assign(:modal_mode, :new)
             |> assign(:modal_book, nil)
             |> put_flash(:info, "Book updated successfully")}

          {:error, changeset} ->
            IO.inspect(changeset.errors, label: "BOOK UPDATE ERRORS")
            {:noreply,
             socket
             |> put_flash(:error, "Failed to update book")}
        end
    end
  end

  def handle_event("get_all_books", _params, socket) do
    {:noreply,
     socket
     |> assign(:books, Catalog.list_books())
     |> put_flash(:info, "Books fetched")}
  end

  def handle_event("delete_book", %{"id" => id}, socket) do
    id = String.to_integer(id)
    case Catalog.get_book!(id) do
      book ->
        {:ok, _deleted_book} = Catalog.delete_book(book)
        {:noreply,
         socket
         |> assign(:books, Catalog.list_books())
         |> put_flash(:info, "Book deleted")}
    end
  end

  def handle_event("add_mock_books", _params, socket) do
    seed_script = Path.join([:code.priv_dir(:todo_app), "repo", "seeds.exs"])
    Code.eval_file(seed_script)
    {:noreply,
     socket
     |> assign(:books, Catalog.list_books())
     |> put_flash(:info, "Mock books added")}
  end

  defp book_field(book, field, default \\ "") do
    if book, do: Map.get(book, field) || default, else: default
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
    <div class="max-w-screen-md mx-auto p-4">
      <div class="flex justify-between items-center mb-6">
        <h1 class="text-2xl font-bold">Books</h1>
        <div class="flex gap-2">
          <.button phx-click="get_all_books">Refresh</.button>
          <.button phx-click="add_mock_books" variant="primary">
            <.icon name="hero-plus" /> Add mock books
          </.button>
          <.button phx-click="show_new_book_modal" variant="primary">
            <.icon name="hero-plus" /> New Book
          </.button>
        </div>
      </div>

      <table class="table table-zebra w-full">
        <thead>
          <tr>
            <th>Cover</th>
            <th>Name</th>
            <th>Author</th>
            <th>Price</th>
            <th>Published On</th>
            <th>Sales</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <%= for book <- @books do %>
            <tr>
              <td>
                <div class="w-10 h-10 overflow-hidden rounded-md bg-[url('https://placehold.co/150')] bg-cover bg-center">
                  <img src={book.image_url} alt={book.name} class="w-full h-full object-cover" />
                </div>
              </td>
              <td><%= book.name %></td>
              <td><%= book.author %></td>
              <td><b>$</b><%= Decimal.to_string(Decimal.round(book.price, 2)) %></td>
              <td><%= book.published_on %></td>
              <td><%= book.sales %></td>
              <td class="flex gap-2">
                <.button phx-click="edit_book" phx-value-id={book.id}>
                  <.icon name="hero-pencil" />
                </.button>
                <.button
                  phx-click="delete_book"
                  phx-value-id={book.id}
                  data-confirm="Are you sure you want to delete this book?"
                >
                  <.icon name="hero-x-mark" />
                </.button>
              </td>
            </tr>
          <% end %>
        </tbody>
      </table>

      <.modal id="new_book_modal" show={@show_modal} on_cancel={JS.push("hide_new_book_modal")}>
        <div class="space-y-4">
          <h2 class="text-xl font-semibold">
            <%= if @modal_mode == :edit, do: "Edit Book", else: "Create New Book" %>
          </h2>
          <.form
            for={%{}}
            phx-submit={if @modal_mode == :edit and @modal_book && @modal_book.id, do: "update_book", else: "create_book"}
            class="space-y-4"
          >
            <%= if @modal_mode == :edit do %>
              <input type="hidden" name="book[id]" value={@modal_book && @modal_book.id} />
            <% end %>
            <div class="flex gap-2">
              <.input
                type="text"
                name="book[name]"
                value={book_field(@modal_book, :name)}
                label="Book Name"
                placeholder="Enter book name"
                required
              />
              <.input
                type="date"
                name="book[published_on]"
                value={book_field(@modal_book, :published_on)}
                label="Published Date"
                required
              />
            </div>
            <div class="flex gap-2 mb-0 items-baseline" style="align-items: anchor-center">
            <.input
              type="text"
              name="book[image_url]"
              value={book_field(@modal_book, :image_url)}
              label="Image URL"
              placeholder="Enter image URL"
              required
            />
            <%= if book_field(@modal_book, :image_url) not in [nil, ""] do %>
              <div class="h-10 w-10 mb4 bg-cover overflow-hidden rounded-md">
                <img src={book_field(@modal_book, :image_url)} alt={book_field(@modal_book, :name)} class="w-full h-full object-cover" />
              </div>
            <% end %>
            </div>
            <.input
              type="text"
              name="book[about]"
              value={book_field(@modal_book, :about)}
              label="About"
              placeholder="Enter about"
              required
            />
            <.input
              type="text"
              name="book[author]"
              value={book_field(@modal_book, :author)}
              label="Author"
              placeholder="Enter author name"
              required
            />
            <div class="flex gap-2">
              <.input
                type="number"
                name="book[price]"
                value={book_field(@modal_book, :price)}
                label="Price"
                placeholder="0.00"
                step="0.01"
                min="0"
                required
              />
              <.input
                type="number"
                name="book[sales]"
                value={book_field(@modal_book, :sales)}
                label="Sales"
                placeholder="0"
                step="1"
                min="0"
                required
              />
              <.input
                type="number"
                name="book[reviews_count]"
                value={book_field(@modal_book, :reviews_count)}
                label="Reviews Count"
                placeholder="0"
                step="1"
                min="0"
                required
              />
              <.input
                type="number"
                name="book[rating]"
                value={book_field(@modal_book, :rating)}
                label="Rating"
                placeholder="0.0"
                step="0.1"
                min="0"
                max="5"
                required
              />
            </div>
            <div class="flex gap-2 justify-end">
              <.button type="button" phx-click="hide_new_book_modal">Cancel</.button>
              <.button
                type="submit"
                variant="primary"
                phx-disable-with={
                  if @modal_mode == :edit and @modal_book != nil do
                    "Updating..."
                  else
                    "Creating..."
                  end
                }
              >
                <%= if @modal_mode == :edit, do: "Update Book", else: "Create Book" %>
              </.button>
            </div>
          </.form>
        </div>
      </.modal>
    </div>
    </Layouts.app>
    """
  end
end
