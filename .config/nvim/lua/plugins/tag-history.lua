local M = {}

local function notify(message, level)
  vim.notify(message, level, { title = "TagHistory" })
end

local function run_git(args)
  local result = vim.system(args, { text = true }):wait()

  if result.code ~= 0 then
    local message = vim.trim(result.stderr or result.stdout or "")
    if message == "" then
      message = table.concat(args, " ") .. " failed"
    end
    notify(message, vim.log.levels.ERROR)
    return nil
  end

  return vim.split(result.stdout or "", "\n", { trimempty = true })
end

function M._extract_prefixes(tags)
  local seen = {}
  local prefixes = {}

  for _, tag in ipairs(tags) do
    local prefix = tag:match("^(.+)/v%d+%.%d+%.%d+[%w%._%-%+]*$")
    if prefix and not seen[prefix] then
      seen[prefix] = true
      table.insert(prefixes, prefix)
    end
  end

  table.sort(prefixes)
  return prefixes
end

function M._tag_list_args(prefix)
  return { "git", "tag", "--list", prefix .. "/v*", "--sort=-version:refname" }
end

local function get_prefixes()
  local tags = run_git({ "git", "tag" })
  if not tags then
    return nil
  end

  return M._extract_prefixes(tags)
end

local function open_tags_buffer(prefix, tags)
  local buf = vim.api.nvim_create_buf(false, true)

  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].modifiable = true
  vim.bo[buf].filetype = "git-tag-history"

  vim.api.nvim_buf_set_name(buf, "tag-history://" .. prefix)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, tags)

  vim.cmd("split")
  vim.api.nvim_win_set_buf(0, buf)
end

local function show_tags(prefix)
  local tags = run_git(M._tag_list_args(prefix))
  if not tags then
    return
  end

  if #tags == 0 then
    notify("No tags found for " .. prefix, vim.log.levels.WARN)
    return
  end

  open_tags_buffer(prefix, tags)
end

local function picker_items(prefixes)
  return vim.tbl_map(function(prefix)
    return { text = prefix }
  end, prefixes)
end

function M.pick()
  local prefixes = get_prefixes()
  if not prefixes then
    return
  end

  if #prefixes == 0 then
    notify("No tag prefixes found", vim.log.levels.WARN)
    return
  end

  local ok, snacks = pcall(require, "snacks")
  if not ok or not snacks.picker then
    notify("Snacks.nvim picker is not available", vim.log.levels.ERROR)
    return
  end

  snacks.picker({
    title = "Tag Prefixes",
    items = picker_items(prefixes),
    format = "text",
    preview = "none",
    confirm = function(picker, item)
      picker:close()
      if item then
        show_tags(item.text)
      end
    end,
  })
end

return {
  "folke/snacks.nvim",
  init = function()
    vim.api.nvim_create_user_command("TagHistory", function()
      M.pick()
    end, {})
  end,
  tag_history = M,
}
