defmodule NebulaChat.Bots.PingBot do
  use NebulaChat.Bots.Bot

  alias NebulaChat.Chat.Room

  def handle_message(%{room: room, message: %{type: :command, cmd: "ping"}}) do
    Room.send_message(room, "PingBot 🤖", "pong ⚡")
  end

  def handle_message(_), do: :ok
end
