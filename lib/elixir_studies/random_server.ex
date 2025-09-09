defmodule ElixirStudies.RandomServer do
  use GenServer

  def init(:ok) do
    {:ok, %{}}
  end

  def start_link(_) do
    GenServer.start_link(__MODULE__, :ok, name: :random_server)
  end

  def handle_cast(:write, _) do
    ElixirStudies.WriteRandomNumber.write()
    {:noreply, %{}}
  end
end
