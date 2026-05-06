defmodule NebulaChat.Bots.Loader do
  def load(file) do
    Code.compile_file(file)
  end
end
