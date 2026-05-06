defmodule NebulaChat.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      NebulaChat.Chat.RoomSupervisor,
      NebulaChat.Bots.BotManager
    ]

    opts = [strategy: :one_for_one, name: NebulaChat.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
