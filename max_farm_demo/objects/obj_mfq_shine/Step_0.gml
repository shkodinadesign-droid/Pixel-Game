// ===== ФЕРМА: ОТБЛЕСК НА ОКНАХ (STEP), b94 — раз в 6-12 с по окну пробегает косая полоса света =====
if (variable_global_exists("paused") && global.paused) exit;
if (instance_exists(target)) depth = target.depth - 1;
for (var i = 0; i < array_length(timers); i++) { timers[i] += 1; if (timers[i] > 46) timers[i] = -irandom_range(360, 720); }
