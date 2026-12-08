-- Turns the poster's layout divs into calls of the Typst functions defined in
-- typst-template.typ, so the .qmd holds no raw Typst.
--
--   ::: {.cols widths="1,1.35" .tinted}   columns side by side; children are .col
--   ::: {.panel}                          tinted panel across the full width
--   ::: {.note}                           small grey print (plot captions)
--   ::: {.decision}                       highlighted box under a plot: the
--                                         decision the finding informs
--   ::: {.flow sources="A, B" hub="X" hub-note="..." outputs="C, D"}   diagram
--       sources can be grouped under labels: sources="Label: A, B; Other label: C"
--       optional join="ORCID, DOI" join-label="Joined by identifiers" adds a
--       dashed box under the sources
--   ::: {.steps}                          numbered steps; children are .step
--                                         (with a title attribute) and one
--                                         optional .aside as the last column

local function raw(s)
  return pandoc.RawBlock("typst", s)
end

local function wrap(open, blocks, close)
  local out = pandoc.List({ raw(open) })
  out:extend(blocks)
  out:insert(raw(close))
  return out
end

-- A Typst string literal
local function str(s)
  return '"' .. s:gsub("\\", "\\\\"):gsub('"', '\\"') .. '"'
end

-- "A, B, C" -> ("A", "B", "C",)
local function str_tuple(s)
  local items = {}
  for item in (s or ""):gmatch("[^,]+") do
    items[#items + 1] = str(item:match("^%s*(.-)%s*$")) .. ","
  end
  return "(" .. table.concat(items, " ") .. ")"
end

-- "Label: A, B; Other: C" -> (("Label", ("A", "B",)), ("Other", ("C",)),)
-- A group without a colon gets an empty label.
local function group_tuple(s)
  local groups = {}
  for part in (s or ""):gmatch("[^;]+") do
    local label, items = part:match("^%s*(.-)%s*:%s*(.*)$")
    if not label then
      label, items = "", part
    end
    groups[#groups + 1] = "(" .. str(label) .. ", " .. str_tuple(items) .. "),"
  end
  return "(" .. table.concat(groups, " ") .. ")"
end

local function children(el, class)
  return el.content:filter(function(b)
    return b.t == "Div" and b.classes:includes(class)
  end)
end

function Div(el)
  if el.classes:includes("note") then
    return wrap("#note[", el.content, "]")
  end

  if el.classes:includes("decision") then
    return wrap("#decision[", el.content, "]")
  end

  if el.classes:includes("panel") then
    return wrap("#panel[", el.content, "]")
  end

  if el.classes:includes("flow") then
    local a = el.attributes
    return raw("#flow(sources: " .. group_tuple(a.sources) .. ", hub: " .. str(a.hub or "")
      .. ", hub-note: " .. str(a["hub-note"] or "") .. ", outputs: " .. str_tuple(a.outputs)
      .. ", join: " .. str_tuple(a.join) .. ", join-label: " .. str(a["join-label"] or "") .. ")")
  end

  if el.classes:includes("cols") then
    local cols = children(el, "col")
    local widths = {}
    for w in (el.attributes.widths or ""):gmatch("[^,%s]+") do
      widths[#widths + 1] = w
    end
    local spec = {}
    for i = 1, #cols do
      spec[i] = (widths[i] or "1") .. "fr,"
    end
    local out = pandoc.List({ raw("#poster-cols(columns: (" .. table.concat(spec, " ")
      .. "), tinted: " .. tostring(el.classes:includes("tinted")) .. ",") })
    for _, col in ipairs(cols) do
      out:extend(wrap("[", col.content, "],"))
    end
    out:insert(raw(")"))
    return out
  end

  if el.classes:includes("steps") then
    local aside = children(el, "aside")
    local out = pandoc.List({ raw("#poster-steps(aside: " .. tostring(#aside > 0) .. ",") })
    for i, step in ipairs(children(el, "step")) do
      out:extend(wrap("poster-step(" .. str(tostring(i)) .. ", " .. str(step.attributes.title or "") .. ")[",
        step.content, "],"))
    end
    for _, a in ipairs(aside) do
      out:extend(wrap("align(center)[", a.content, "],"))
    end
    out:insert(raw(")"))
    return out
  end
end
