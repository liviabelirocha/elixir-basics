import Config

config :elixir_studies, ElixirStudies.Scheduler,
  jobs: [
    # Every minute
    {"* * * * *", fn -> GenServer.cast(:random_server, :write) end}
  ]
