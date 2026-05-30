defmodule Cinder.Renderers.SortArrow do
  @moduledoc """
  Shared sort-direction indicator.

  Renders the heroicon used to show a column's sort state. Used by both the
  table header and the list/grid sort controls so every layout shows the same
  indicator, driven entirely by the `sort_*_icon_name` / `sort_*_icon_class`
  theme properties (no literal-text glyphs).
  """

  use Phoenix.Component

  attr :sort_direction, :any, required: true, doc: "the column's current sort direction, or nil"
  attr :theme, :map, required: true
  attr :loading, :boolean, default: false

  def sort_arrow(assigns) do
    ~H"""
    <span class={Map.get(@theme, :sort_arrow_wrapper_class, "inline-block ml-1")}>
      <%= case @sort_direction do %>
        <% direction when direction in [:asc, :asc_nils_first, :asc_nils_last] -> %>
          <.icon
            name={Map.get(@theme, :sort_asc_icon_name, "hero-chevron-up")}
            class={[Map.get(@theme, :sort_asc_icon_class, "w-3 h-3 inline"), (@loading && "animate-pulse" || "")]}
          />
        <% direction when direction in [:desc, :desc_nils_first, :desc_nils_last] -> %>
          <.icon
            name={Map.get(@theme, :sort_desc_icon_name, "hero-chevron-down")}
            class={[Map.get(@theme, :sort_desc_icon_class, "w-3 h-3 inline"), (@loading && "animate-pulse" || "")]}
          />
        <% _ -> %>
          <.icon
            name={Map.get(@theme, :sort_none_icon_name, "hero-chevron-up-down")}
            class={Map.get(@theme, :sort_none_icon_class, "w-3 h-3 inline opacity-30")}
          />
      <% end %>
    </span>
    """
  end

  defp icon(%{name: _, class: _} = assigns) do
    ~H"""
    <span class={[@name, @class]} />
    """
  end
end
