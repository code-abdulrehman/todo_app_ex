# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     TodoApp.Repo.insert!(%TodoApp.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias TodoApp.Todos.Todo
alias TodoApp.Repo

Repo.insert!(%Todo{title: "Buy groceries", description: "Buy groceries", completed: false})
Repo.insert!(%Todo{title: "Read a book", description: "Read a book", completed: false})
Repo.insert!(%Todo{title: "Walk the dog", description: "Walk the dog", completed: true})
Repo.insert!(%Todo{title: "Write Elixir code", description: "Write Elixir code", completed: false})
Repo.insert!(%Todo{title: "Call mom", description: "Call mom", completed: true})

alias TodoApp.Catalog.Book
Repo.insert!(%Book{name: "The Great Gatsby", image_url: "https://placehold.co/150", author: "F. Scott Fitzgerald", price: 10.99, published_on: ~D[1925-04-10], sales: 1000000, reviews_count: 1000, rating: 4.5})
Repo.insert!(%Book{name: "1984", image_url: "https://placehold.co/150/purple/white", author: "George Orwell", price: 12.99, published_on: ~D[1949-06-08], sales: 2000000, reviews_count: 2000, rating: 4.8})
Repo.insert!(%Book{name: "To Kill a Mockingbird", image_url: "https://placehold.co/150/blue/white", author: "Harper Lee", price: 14.99, published_on: ~D[1960-07-11], sales: 3000000, reviews_count: 3000, rating: 4.7})
Repo.insert!(%Book{name: "Pride and Prejudice", image_url: "https://placehold.co/150/red/white", author: "Jane Austen", price: 16.99, published_on: ~D[1813-01-28], sales: 4000000, reviews_count: 4000, rating: 4.6})
Repo.insert!(%Book{name: "The Catcher in the Rye", image_url: "https://placehold.co/150/teal/white", author: "J.D. Salinger", price: 18.99, published_on: ~D[1951-07-16], sales: 5000000, reviews_count: 5000, rating: 4.4})
Repo.insert!(%Book{name: "The Great Gatsby", image_url: "https://placehold.co/150/", author: "F. Scott Fitzgerald", price: 10.99, published_on: ~D[1925-04-10], sales: 1000000, reviews_count: 1000, rating: 4.5})
Repo.insert!(%Book{name: "The Great Gatsby", image_url: "https://placehold.co/150/orange/white", author: "F. Scott Fitzgerald", price: 10.99, published_on: ~D[1925-04-10], sales: 1000000, reviews_count: 1000, rating: 4.5})
