defmodule TodoApp.CatalogFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `TodoApp.Catalog` context.
  """

  @doc """
  Generate a book.
  """
  def book_fixture(attrs \\ %{}) do
    {:ok, book} =
      attrs
      |> Enum.into(%{
        about: "some about",
        author: "some author",
        name: "some name",
        price: "120.5",
        published_on: ~D[2025-08-25],
        rating: 120.5,
        reviews_count: 42,
        sales: 42
      })
      |> TodoApp.Catalog.create_book()

    book
  end
end
