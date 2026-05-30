defmodule Cinder.Renderers.SortControlsTest do
  use ExUnit.Case, async: true
  import Phoenix.LiveViewTest

  alias Cinder.Renderers.SortControls

  defp assigns(sort_by) do
    %{
      columns: [%{field: "name", label: "Name", sortable: true}],
      sort_by: sort_by,
      sort_label: "Sort by:",
      theme: Cinder.Theme.default(),
      myself: nil
    }
  end

  test "renders a heroicon (not a literal-text glyph) for an ascending sort" do
    html = render_component(&SortControls.render/1, assigns([{"name", :asc}]))

    assert html =~ "hero-chevron-up"
    refute html =~ "↑"
    refute html =~ "↓"
  end

  test "renders the descending heroicon for a descending sort" do
    html = render_component(&SortControls.render/1, assigns([{"name", :desc}]))

    assert html =~ "hero-chevron-down"
    refute html =~ "↓"
  end

  test "renders no sort indicator for an unsorted column" do
    html = render_component(&SortControls.render/1, assigns([]))

    refute html =~ "hero-chevron"
  end
end
