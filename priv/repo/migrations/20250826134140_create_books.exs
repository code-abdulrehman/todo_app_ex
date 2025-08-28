defmodule TodoApp.Repo.Migrations.CreateBooks do
  use Ecto.Migration

  def change do
    create table(:books) do
      add :name, :string
      add :about, :text
      add :image_url, :string
      add :author, :string
      add :price, :decimal
      add :published_on, :date
      add :sales, :integer
      add :reviews_count, :integer
      add :rating, :float

      timestamps(type: :utc_datetime)
    end
  end
end
