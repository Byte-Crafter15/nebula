defmodule NebulaChat.Chat.RoomSupervisor do
  use DynamicSupervisor

  def start_link(_) do
    DynamicSupervisor.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def init(:ok) do
    DynamicSupervisor.init(strategy: :one_for_one)
  end

  def start_room(name) do
    spec = {NebulaChat.Chat.Room, name}
    DynamicSupervisor.start_child(__MODULE__, spec)
  end
end	
