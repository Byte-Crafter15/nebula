defmodule NebulaChatTest do
  use ExUnit.Case
  doctest NebulaChat

  test "greets the world" do
    assert NebulaChat.hello() == :world
  end
end
