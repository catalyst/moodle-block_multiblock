@block @block_multiblock @javascript
Feature: Switching between panels in Carousel and two-column Tabs
  In order to view each section of a Multiblock
  As a user
  I need to be able to switch panels and return to the first one

  Scenario Outline: Switching panels in <layout>
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | teacher1 | Teacher   | One      | teacher@example.com  |
    When I log in as "teacher1"
    And I enable editing mode whilst on the dashboard
    And I add the "Multiblock" block
    And I configure the "Multiblock" block
    And I expand all fieldsets
    And I set the field "Multiblock presentation style" to "<layout>"
    And I set the field "Region" to "content"
    And I press "Save changes"
    And I manage the contents of "Multiblock" block
    And I expand all fieldsets
    And I add the HTML block field
    And I set the title of the HTML block to "First Item"
    And I set the field "Content" to "Content for the first item"
    And I press "Save and return to manage"
    And I expand all fieldsets
    And I add the HTML block field
    And I set the title of the HTML block to "Second Item"
    And I set the field "Content" to "Content for the second item"
    And I press "Save and return to manage"
    And I expand all fieldsets
    And I add the HTML block field
    And I set the title of the HTML block to "Third Item"
    And I set the field "Content" to "Content for the third item"
    And I press "Save and display"
    Then I should see "Content for the first item" in the ".block_multiblock" "css_element"
    And I should not see "Content for the third item" in the ".block_multiblock" "css_element"
    When I click on "<last>" "css_element" in the ".block_multiblock" "css_element"
    Then I should see "Content for the third item" in the ".block_multiblock" "css_element"
    And I should not see "Content for the first item" in the ".block_multiblock" "css_element"
    When I click on "<first>" "css_element" in the ".block_multiblock" "css_element"
    Then I should see "Content for the first item" in the ".block_multiblock" "css_element"
    And I should not see "Content for the third item" in the ".block_multiblock" "css_element"

    Examples:
      | layout                      | last                     | first                     |
      | Carousel                    | .carousel-control-prev   | .carousel-control-next    |
      | Tabs: Columns: 2 (66% / 33%) | .nav-tabs li:last-child a | .nav-tabs li:first-child a |
