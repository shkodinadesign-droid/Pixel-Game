// ===== ФОНТАН (STEP) =====
t++;
for (var i = 0; i < array_length(sparks); i++) if (instance_exists(sparks[i]))
    sparks[i].image_alpha = 0.35 + 0.65 * abs(sin((t + i * 37) / 34));
