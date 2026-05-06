defmodule NebulaChat.Bots.BotManager do
  use GenServer

  def start_link(_) do
    GenServer.start_link(__MODULE__, %{}, name: __MODULE__)
  end

  def register_bot(room, bot_module) do
    GenServer.cast(__MODULE__, {:register, room, bot_module})
  end

  def dispatch(room, message) do
    GenServer.cast(__MODULE__, {:dispatch, room, message})
  end

  def init(state), do: {:ok, state}

  # ───────── REGISTER BOT ─────────
  def handle_cast({:register, room, bot_module}, state) do
    {:ok, pid} = bot_module.start_link(room)

    # store PID, not module
    new_state =
      Map.update(state, room, [pid], fn bots ->
        [pid | bots]
      end)

    {:noreply, new_state}
  end

  # ───────── DISPATCH MESSAGE ─────────
  def handle_cast({:dispatch, room, message}, state) do
    case Map.get(state, room) do
      nil ->
        :ok

      bots ->
        Enum.each(bots, fn pid ->
          send(pid, {:message, message})
        end)
    end

    {:noreply, state}
  end
end
