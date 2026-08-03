local devicons = require("nvim-web-devicons")

function _G.MyTabLine()
  local s = ""

  for i = 1, vim.fn.tabpagenr("$") do
    local winnr = vim.fn.tabpagewinnr(i)
    local buflist = vim.fn.tabpagebuflist(i)
    local bufnr = buflist[winnr]

    local filename = vim.fn.bufname(bufnr)

    if filename == "" then
      filename = "[No Name]"
    else
      filename = vim.fn.fnamemodify(filename, ":t")
    end

    local extension = vim.fn.fnamemodify(filename, ":e")

    local icon, icon_hl =
      devicons.get_icon(filename, extension, { default = true })

    if i == vim.fn.tabpagenr() then
      s = s .. "%#TabLineSel#"
    else
      s = s .. "%#TabLine#"
    end

    s = s .. " " .. i .. ": "

    -- highlight de l'icone
    if icon_hl then
      s = s .. "%#" .. icon_hl .. "#"
    end

    s = s .. icon .. " "

    -- revenir au highlight du tab
    if i == vim.fn.tabpagenr() then
      s = s .. "%#TabLineSel#"
    else
      s = s .. "%#TabLine#"
    end

    s = s .. filename .. " "
  end

  return s
end

vim.o.tabline = "%!v:lua.MyTabLine()"
