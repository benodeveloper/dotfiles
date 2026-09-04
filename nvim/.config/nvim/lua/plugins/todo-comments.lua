require("todo-comments").setup({
  signs = true,

  keywords = {
    TODO = {
      icon = " ",
      color = "info",
    },

    FIXME = {
      icon = " ",
      color = "error",
    },

    HACK = {
      icon = " ",
      color = "warning",
    },

    WARN = {
      icon = " ",
      color = "warning",
    },

    NOTE = {
      icon = "󰋼 ",
      color = "hint",
    },

    PERF = {
      icon = " ",
      color = "default",
    },
  },

  colors = {
    error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
    warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
    info = { "DiagnosticInfo", "#2563EB" },
    hint = { "DiagnosticHint", "#10B981" },
    default = { "Identifier", "#7C3AED" },
  },
})
