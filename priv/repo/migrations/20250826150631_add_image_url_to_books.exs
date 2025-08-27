defmodule TodoApp.Repo.Migrations.AddImageUrlToBooks do
  use Ecto.Migration

  def change do
    alter table(:books) do
      add :image_url, :string
    end
  end
end
