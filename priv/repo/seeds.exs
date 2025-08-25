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
