-- return {}
return {
  "sphamba/smear-cursor.nvim",
  opts = {
    enabled = true,
    smear_between_buffers = false,
    --FASTER
    --stiffness = 0.8,
    --trailing_stiffness = 0.5,
    --distance_stop_animating = 0.5,

    --SMOOTH CURSOR WITHOUT SMEAR
    --stiffness = 0.5,
    --trailing_stiffness = 0.49,
    --never_draw_over_target = false,
    
    --SMOOTH CARET (VSCODE STYLE)
    legacy_computing_symbols_support = true,
    distance_stop_animating_vertical_bar = 0.1,
  },
}
