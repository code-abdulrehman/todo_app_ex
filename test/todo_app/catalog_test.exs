defmodule TodoApp.CatalogTest do
  use TodoApp.DataCase

  alias TodoApp.Catalog

  describe "books" do
    alias TodoApp.Catalog.Book

    import TodoApp.CatalogFixtures

    @invalid_attrs %{name: nil, author: nil, about: nil, price: nil, published_on: nil, sales: nil, reviews_count: nil, rating: nil}

    test "list_books/0 returns all books" do
      book = book_fixture()
      assert Catalog.list_books() == [book]
    end

    test "get_book!/1 returns the book with given id" do
      book = book_fixture()
      assert Catalog.get_book!(book.id) == book
    end

    test "create_book/1 with valid data creates a book" do
      valid_attrs = %{name: "some name", author: "some author", about: "some about", price: "120.5", published_on: ~D[2025-08-25], sales: 42, reviews_count: 42, rating: 120.5}

      assert {:ok, %Book{} = book} = Catalog.create_book(valid_attrs)
      assert book.name == "some name"
      assert book.author == "some author"
      assert book.about == "some about"
      assert book.price == Decimal.new("120.5")
      assert book.published_on == ~D[2025-08-25]
      assert book.sales == 42
      assert book.reviews_count == 42
      assert book.rating == 120.5
    end

    test "create_book/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Catalog.create_book(@invalid_attrs)
    end

    test "update_book/2 with valid data updates the book" do
      book = book_fixture()
      update_attrs = %{name: "some updated name", author: "some updated author", about: "some updated about", price: "456.7", published_on: ~D[2025-08-26], sales: 43, reviews_count: 43, rating: 456.7}

      assert {:ok, %Book{} = book} = Catalog.update_book(book, update_attrs)
      assert book.name == "some updated name"
      assert book.author == "some updated author"
      assert book.about == "some updated about"
      assert book.price == Decimal.new("456.7")
      assert book.published_on == ~D[2025-08-26]
      assert book.sales == 43
      assert book.reviews_count == 43
      assert book.rating == 456.7
    end

    test "update_book/2 with invalid data returns error changeset" do
      book = book_fixture()
      assert {:error, %Ecto.Changeset{}} = Catalog.update_book(book, @invalid_attrs)
      assert book == Catalog.get_book!(book.id)
    end

    test "delete_book/1 deletes the book" do
      book = book_fixture()
      assert {:ok, %Book{}} = Catalog.delete_book(book)
      assert_raise Ecto.NoResultsError, fn -> Catalog.get_book!(book.id) end
    end

    test "change_book/1 returns a book changeset" do
      book = book_fixture()
      assert %Ecto.Changeset{} = Catalog.change_book(book)
    end
  end
end
