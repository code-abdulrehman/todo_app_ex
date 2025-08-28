defmodule TodoApp.Repo.Migrations.DropUsersAndTenantsTables do
  use Ecto.Migration

  def change do
    drop table(:users)
    drop table(:tenants)
  end
end
