require "test_helper"

class LookbooksControllerTest < ActionDispatch::IntegrationTest
  setup do
    ensure_tailwind_build
    self.class.load_lookbook_preview_index
  end

  test "renders a component preview in the lookbooks layout" do
    assert Lookbook::Engine.previews.find_scenario_by_path("detail_row/default"),
           "Lookbook preview index is missing detail_row/default"

    get "/design-system/preview/detail_row/default"

    assert_response :success
    assert_select "title", "Component Preview"
    assert_select "body", text: /TARGET 00023 SAN MATEO CA/
  end

  test "does not rebuild the Lookbook preview index during tests" do
    assert_equal false, Lookbook.config.reload_on_change
    assert_not Lookbook::Engine.reloading?
  end
end
