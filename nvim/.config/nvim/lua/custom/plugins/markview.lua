-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- Markdown (and more) previewer that renders inside the buffer
  'OXY2DEV/markview.nvim',
  -- The plugin lazy loads itself, and it needs to load after the colorscheme
  -- (priority 1000) so the highlight groups resolve correctly.
  lazy = false,
  dependencies = {
    -- Completion source for `blink.cmp` (links, callouts, emoji, ...)
    'saghen/blink.cmp',
    -- Auto-fit and word-wrap wide tables to the window width
    {
      'gunasekar/markview-smart-tables.nvim',
      opts = {
        wrap_width = 0.9, -- max table width as a fraction of the window
        wrap_minwidth = 5, -- smallest a column may shrink to
      },
    },
  },
  opts = {
    renderers = {
      markdown_table = function(buffer, item)
        require('markview-smart-tables').render(buffer, item)
      end,
    },
    preview = {
      -- Fitted tables hide their source lines (cursor goes invisible), so
      -- reveal the raw markdown under the cursor while navigating/editing.
      hybrid_modes = { 'n', 'v', 'V', 'i' },
    },
  },
}
