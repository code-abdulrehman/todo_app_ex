defmodule TodoApp.Repo.Migrations.CreateLinks do
  use Ecto.Migration

  def change do
    create table(:links) do
      add :name, :string
      add :org_url, :text
      add :short_url, :string

      timestamps(type: :utc_datetime)
    end
  end
end
