vim.fn["ddu#custom#patch_global"]({
    ui = 'ff',
    uiParams = {
	ff = {
	    split = 'floating',
	    floatingBorder = 'rounded',
	    previewFloating = true,
	    previewFloatingBorder = 'rounded',
	    previewSplit = 'horizontal',
	},
    },
    sourceOptions = {
        _ = {
            matchers = {'matcher_substring'}
        }
    }
})

vim.fn["ddu#custom#patch_local"]('node-files', {
      sources = {'file_rec'},
      sourceParams = {
        file_rec = {
            ignoredDirectories = {'.git', 'node_modules'}
        }
    }
})

vim.fn["ddu#custom#patch_local"]('whole-files', {
    sources = {'file_rec'},
    sourceParams = {
        file_rec = {
            ignoredDirectories = {}
        }
    },
    sourceOptions = {
        file_rec = {
            maxItems = 50000
        }
    }
})

-- add auto command on ddu-ui

local autoCmd = vim.api.nvim_create_autocmd

autoCmd('FileType', {
    pattern = "ddu-ff",
    callback = function()
        vim.api.nvim_buf_set_keymap(
	  0, "n", "e",
	  "<Cmd>call ddu#ui#do_action('itemAction', {'name': 'open'})<CR>",
	  {noremap = true}
	)
    end
})

-- add ddu keymap
vim.keymap.set("n", "p", "<Cmd>call ddu#ui#do_action('togglePreview')<CR>")
-- TODO: ddu をclose したときに、preview もいっしょに close する必要
-- TODO: preview を表示したときに、表示くずれが発生するので column の指定が必要
-- TODO: つねに表示させててもいいかも

-- add command

local addCmd = vim.api.nvim_create_user_command

addCmd('DduFiles', function()
    vim.fn["ddu#start"]({
        name = 'node-files',
        sourceOptions = {
            file_rec = {
                path = vim.fn.getcwd()
            }
        }
    })
end, {})

addCmd('DduWholeFiles', function()
    vim.fn["ddu#start"]({
        name = 'whole-files',
	sourceOptions = {
            file_rec = {
              path = vim.fn.getcwd()
	    }
	}
    })
end, {})
