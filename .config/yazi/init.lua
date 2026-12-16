require("yamb"):setup({
	-- Keys must be unique and non-empty: empty keys produce a trailing \t in
	-- yamb's bookmark file, which `fzf_find` strips as whitespace, then its
	-- parse regex fails and jumps silently no-op. Dummy `xN` values — `b`
	-- (fzf jump) doesn't use them; `ug` (jump_by_key) will break on these
	-- since they're not valid single-key binds, but we don't have that bound.
	bookmarks = {
		{ tag = "atomic",                       path = "/Users/marius/work/atomic/",                   key = "x1" },
		{ tag = "atomic-bench",                 path = "/Users/marius/work/atomic-bench/",             key = "x2" },
		{ tag = "plotly-three",                 path = "/Users/marius/work/plotly-three.js/",          key = "x3" },
		{ tag = "openfoam-three",               path = "/Users/marius/work/openfoam-three.js/",        key = "x4" },
		{ tag = "atomic (strangelove)",         path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/atomic/",              key = "x5" },
		{ tag = "atomic-bench (strangelove)",   path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/atomic-bench/",        key = "x6" },
		{ tag = "plotly-three (strangelove)",   path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/plotly-three.js/",     key = "x7" },
		{ tag = "openfoam-three (strangelove)", path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/openfoam-three.js/",   key = "x8" },
		{ tag = "share/genie",                  path = "/mnt/nfs/nomad/dev/share/genie/",              key = "x9" },
		{ tag = "share/kraken",                 path = "/mnt/nfs/nomad/dev/share/kraken/",             key = "x10" },
		{ tag = "atomic/julia/Kraken",                  path = "/Users/marius/work/atomic/julia/Kraken/",          key = "x11" },
		{ tag = "atomic/julia/Kraken (strangelove)",    path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/atomic/julia/Kraken/",     key = "x12" },
		{ tag = "atomic/genie",                         path = "/Users/marius/work/atomic/genie/",                 key = "x13" },
		{ tag = "atomic/genie (strangelove)",           path = "/mnt/strangelove-clusterfs/home/marius@atomic.industries/atomic/genie/",            key = "x14" },
		{ tag = "nucleus (cloudmounter)",               path = "/Users/marius/Library/CloudStorage/CloudMounter-nucleus/", key = "x15" },
	},
	jump_notify = false,
	cli = "fzf",
	keys = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
	path = os.getenv("HOME") .. "/.config/yazi/bookmark",
})

-- Show hostname on the status bar
Status:children_add(function()
	if ya.target_family() ~= "unix" then
		return ui.Line({})
	end
	local host = " " .. ya.user_name() .. "@" .. ya.host_name() .. " "
	return ui.Line {
		ui.Span(th.status.sep_left.open):fg("green"):bg("reset"),
		ui.Span(host):fg("black"):bg("green"),
		ui.Span(th.status.sep_left.close):fg("green"):bg("reset"),
	}
end, 500, Status.LEFT)
