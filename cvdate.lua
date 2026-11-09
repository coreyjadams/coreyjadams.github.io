-- Right-align [date]{.cvdate} spans in the Typst/PDF CV (HTML uses CSS float).
function Span(el)
  if quarto.doc.is_format("typst") and el.classes:includes("cvdate") then
    local out = { pandoc.RawInline("typst", "#h(1fr)#text(fill: luma(90))[") }
    for _, i in ipairs(el.content) do table.insert(out, i) end
    table.insert(out, pandoc.RawInline("typst", "]"))
    return out
  end
end
