defmodule Mix.Tasks.Write do
  @moduledoc """
  Write Task documentation.
  `$ mix write`
  """
  use Mix.Task

  @shortdoc "Writes a random number on file.txt"
  def run(_) do
    ElixirStudies.WriteRandomNumber.write()
  end
end
