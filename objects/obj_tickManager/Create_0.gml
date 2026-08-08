var _level = global.levelCatalog[global.currentLevel];
tick       = variable_struct_exists(_level, "tickInterval") ? _level.tickInterval : 0.3;

tickInterval = tick;
tickTimer    = 0;

tickCount    = 0;
phase = [phase_movement, phase_attack, phase_interaction];