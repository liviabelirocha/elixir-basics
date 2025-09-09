defmodule ElixirStudies.Application do
  use Application

  def start(_type, _args) do
    children = [
      ElixirStudies.Scheduler,
      ElixirStudies.RandomServer
    ]

    opts = [
      strategy: :one_for_one,
      name: ElixirStudies.Supervisor
    ]

    Supervisor.start_link(children, opts)
  end
end
