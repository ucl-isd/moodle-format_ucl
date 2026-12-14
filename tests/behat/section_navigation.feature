@format @format_ucl
Feature: Moving a section updates section navigation links
  In order to move section
  As a user
  I need the section navigation links to update

  Background:
    Given the following "course" exists:
      | fullname      | Course 1 |
      | shortname     | C1       |
      | format        | ucl      |
      | coursedisplay | 0        |
      | numsections   | 5        |
      | initsections  | 1        |
    And the following "user preferences" exist:
      | user  | preference               | value |
      | admin | behat_keep_drawer_closed | 1     |
      | admin | drawer-open-block        | 0     |

  @javascript
  Scenario: Move section action updates section navigation
    Given I log in as "admin"
    And I am on "Course 1" course homepage with editing mode on
    When I am on the "Course 1 > Section 2" "course > section" page
    Then I should see "Section 1" in the ".behat-previous-section" "css_element"
    And I should see "Section 3" in the ".behat-next-section" "css_element"
    And I open ucl section "Section 2" edit menu
    And I click on "Move" "link" in the ".section-actions" "css_element"
    And I click on "Section 3" "link" in the "Move section" "dialogue"
    And I should see "Section 3" in the ".behat-previous-section" "css_element"
    And I should see "Section 4" in the ".behat-next-section" "css_element"
