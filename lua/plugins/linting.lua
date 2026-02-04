-- lua/plugins/linting.lua
return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        -- 将 markdown 设为空列表，这样打开文件时不会自动运行 markdownlint
        markdown = {},
      },
    },
  },
}
