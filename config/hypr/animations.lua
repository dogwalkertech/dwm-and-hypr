--- ANIMATIONS ---

--- default hyprland beziers
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

hl.curve("Bezier",          { type = "bezier", points = { {0.5, 1},    {0.2, 1}     } })
hl.curve("Spring", { type = "spring", mass = 1, stiffness = 70, damping = 10 })

hl.animation({ leaf = "windows", 	 curve = "default", enabled = true, speed = 5, bezier = "Bezier",   style = "slide"  })
hl.animation({ leaf = "layers", 	enabled = true, speed = 4, bezier = "Bezier", style = "fade"   })
hl.animation({ leaf = "fade", 		enabled = true, speed = 4, bezier = "Bezier", 			})
hl.animation({ leaf = "border", 	enabled = true, speed = 4, bezier = "Bezier" 			})
hl.animation({ leaf = "borderangle", 	enabled = true, speed = 4, bezier = "Bezier" 			})
hl.animation({ leaf = "shadowangle", 	enabled = true, speed = 4, bezier = "Bezier" 			})
hl.animation({ leaf = "glowangle", 	enabled = true, speed = 4, bezier = "Bezier" 			})
hl.animation({ leaf = "workspaces", 	enabled = true, speed = 3, bezier = "Bezier", style = "slide"  })
hl.animation({ leaf = "zoomFactor", 	enabled = true, speed = 4, bezier = "Bezier" 			})
hl.animation({ leaf = "monitorAdded", 	enabled = true, speed = 4, bezier = "Bezier" 			})

