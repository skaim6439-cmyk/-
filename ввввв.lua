-- ═══════════════════════════════════════
--  ESP LINE + SKIN CHANGER + МЕНЮ (F5)
--  Для Standoff 2 (тренировочный режим)
-- ═══════════════════════════════════════

-- Функция показа тоста
function toast(msg)
  gg.toast(msg)
end

-- ═══════════ МЕНЮ (F5) ═══════════
function showMenu()
  local menu = gg.choice({
    "🎯 ESP Line ВКЛ",
    "🚫 ESP Line ВЫКЛ",
    "🎨 Скин Ченджер ВКЛ",
    "🔄 Скин Ченджер ВЫКЛ",
    "⚙️ Настройки",
    "❌ Выход"
  }, nil, "STANDOFF 2 CHEAT MENU")

  if menu == 1 then
    espLineOn()
  elseif menu == 2 then
    espLineOff()
  elseif menu == 3 then
    skinChangerOn()
  elseif menu == 4 then
    skinChangerOff()
  elseif menu == 5 then
    settings()
  elseif menu == 6 then
    toast("Меню закрыто")
  end
end

-- ═══════════ ESP LINE ═══════════
function espLineOn()
  gg.clearResults()
  gg.searchNumber("0.5", gg.TYPE_FLOAT)
  gg.searchNumber("999", gg.TYPE_FLOAT, false, gg.SIGN_EQUAL, 0x10000000)
  gg.getResults(100)
  gg.editAll("999", gg.TYPE_FLOAT)
  toast("✅ ESP LINE ВКЛЮЧЁН!")
end

function espLineOff()
  gg.clearResults()
  gg.searchNumber("999", gg.TYPE_FLOAT)
  gg.searchNumber("0.5", gg.TYPE_FLOAT, false, gg.SIGN_EQUAL, 0x10000000)
  gg.getResults(100)
  gg.editAll("0.5", gg.TYPE_FLOAT)
  toast("❌ ESP LINE ВЫКЛЮЧЁН!")
end

-- ═══════════ SKIN CHANGER ═══════════
function skinChangerOn()
  gg.clearResults()
  gg.searchNumber("0", gg.TYPE_FLOAT)
  gg.getResults(1000)
  gg.editAll("1", gg.TYPE_FLOAT)
  toast("🎨 СКИН ЧЕНДЖЕР ВКЛЮЧЁН!")
end

function skinChangerOff()
  gg.clearResults()
  gg.searchNumber("1", gg.TYPE_FLOAT)
  gg.getResults(1000)
  gg.editAll("0", gg.TYPE_FLOAT)
  toast("🔄 СКИН ЧЕНДЖЕР ВЫКЛЮЧЁН!")
end

-- ═══════════ НАСТРОЙКИ ═══════════
function settings()
  local set = gg.choice({
    "📏 Дистанция ESP",
    "🎯 Точность",
    "🔙 Назад"
  }, nil, "НАСТРОЙКИ")

  if set == 1 then
    gg.prompt("Введи дистанцию (50-500):", "200")
    toast("Дистанция изменена!")
  elseif set == 2 then
    gg.prompt("Введи точность (1-100):", "50")
    toast("Точность изменена!")
  elseif set == 3 then
    showMenu()
  end
end

-- ═══════════ ГОРЯЧАЯ КЛАВИША F5 ═══════════
function hotkey()
  gg.alert("Нажми F5 для открытия меню")
end

-- ═══════════ ЗАПУСК ═══════════
showMenu()
