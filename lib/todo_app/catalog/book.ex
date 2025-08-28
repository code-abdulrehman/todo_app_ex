defmodule TodoApp.Catalog.Book do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :name, :string
    field :about, :string
    field :image_url, :string
    field :author, :string
    field :price, :decimal
    field :published_on, :date
    field :sales, :integer
    field :reviews_count, :integer
    field :rating, :float

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(book, attrs) do
    book
    |> cast(attrs, [:name, :about, :image_url, :author, :price, :published_on, :sales, :reviews_count, :rating])
    |> validate_required([:name, :about, :image_url, :author, :price, :published_on, :sales, :reviews_count, :rating])
  end
end
