defmodule ElixirStudiesTest.WriteRandomNumberTest do
  use ExUnit.Case
  doctest ElixirStudies.WriteRandomNumber

  test "two different writes generate different numbers" do
    ElixirStudies.WriteRandomNumber.write()
    n1 = File.read!(Path.join([:code.priv_dir(:elixir_studies), "file.txt"]))
    ElixirStudies.WriteRandomNumber.write()
    n2 = File.read!(Path.join([:code.priv_dir(:elixir_studies), "file.txt"]))
    refute n1 == n2
  end
end
