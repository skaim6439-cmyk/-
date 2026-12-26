-- Автоматический WH (работает постоянно)
function autoWH()
  gg.clearResults()
  gg.searchNumber("0.5", gg.TYPE_FLOAT)
  local results = gg.getResults(100)
  
  for i, v in ipairs(results) do
    gg.setValues({
      [1] = {
        address = v.address,
        flags = gg.TYPE_FLOAT,
        value = 999
      }
    })
  end
  
  -- Заморозка значений
  gg.addListItems({
    [1] = {
      address = results[1].address,
      flags = gg.TYPE_FLOAT,
      value = 999,
      freeze = true
    }
  })
  
  gg.toast("✅ WH активен и заморожен!")
end

autoWH()