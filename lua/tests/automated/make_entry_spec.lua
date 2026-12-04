local make_entry = require "telescope.make_entry"

describe("gen_from_apropos", function()
  it("includes displayed aliases in the searchable text", function()
    local entry = make_entry.gen_from_apropos { sections = { "3" } } "pclose(3), popen(3)      - process I/O"
    local sorter = require("telescope.sorters").get_fzy_sorter()
    assert.is_true(sorter:score("popen", entry, function()
      return true
    end, function()
      return false
    end))
    assert.equals("pclose", entry.value)
    assert.equals("3", entry.section)
  end)

  it("retains the page name and section from single-name output", function()
    local entry =
      make_entry.gen_from_apropos { sections = { "3" } } "popen (3)            - pipe stream to or from a process"
    assert.equals("popen (3)", entry.ordinal)
    assert.equals("popen", entry.value)
    assert.equals("3", entry.section)
  end)

  it("still excludes sections outside the picker options", function()
    local entry = make_entry.gen_from_apropos { sections = { "1" } } "pclose(3), popen(3)      - process I/O"
    assert.is_nil(entry)
  end)
end)
