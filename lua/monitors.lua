------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
	output   = "DP-1",
	mode     = "3840x2160@240",
	position = "0x0",
	scale    = "1",

	bitdepth = 10,
	cm	 = "hdr",

	vrr	 = 3,

	sdrbrightness = 1.2,
	sdrsaturation = 0.98,

	sdr_min_luminance = 0.005,
	sdr_max_luminance = 250,
})

hl.monitor({
	output   = "DP-2",
	mode     = "3840x2160@240",
	position = "3840x0",
	scale    = "1",

	bitdepth = 10,
	cm	 = "hdr",

	vrr	 = 3,

	sdrbrightness = 1.2,
	sdrsaturation = 0.98,

	sdr_min_luminance = 0.005,
	sdr_max_luminance = 250,
})

