--	 ____       _   _               _     ____        __             _ _   
--	/ ___|  ___| |_| |__  _ __ ___ | |_  |  _ \  ___ / _| __ _ _   _| | |_ 
--	\___ \ / _ \ __| '_ \| '__/ _ \| __| | | | |/ _ \ |_ / _` | | | | | __|
--	 ___) |  __/ |_| | | | | | (_) | |_  | |_| |  __/  _| (_| | |_| | | |_ 
--	|____/ \___|\__|_| |_|_|  \___/ \__| |____/ \___|_|  \__,_|\__,_|_|\__|
--						| |   _   _  __ _                                                      
--						| |  | | | |/ _` |                                                     
--						| |__| |_| | (_| |                                                     
--						|_____\__,_|\__,_|                                                     

-----------------------------------------------------------------------------------
--------------------------EXAMPLE GEARSET------------------------------------------
--sets.precast = {}
--	sets.precast.fc = {
--   	main="Kaja Chopper",
--   	sub="Nepenthe Grip",
--   	head="Flamma Zucchetto",
--   	body="Flamma Korazin",
--   	hands="Flamma Manopolas",
--   	legs="Flamma Dirs",
--   	feet="Hermes' Sandals",
--   	neck="Sanctity Necklace",
--   	waist="Sailfi Belt +1",
--   	left_ear="Eabani Earring",
--   	right_ear="Brutal Earring",
--   	left_ring="Overbearing Ring",
--   	right_ring="Fortified Ring",
--   	back={"Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Damage taken-5%',}},
--}





function get_sets()

-----------------------------------------------------------------------------------
  -- This is the precast section.  It is used for things you want to happen before you start to start to use the ability or spell.
sets.precast = {}
	sets.precast.fc = {

}

-----------------------------------------------------------------------------------
  -- This is the midcast section.  It is used for things you want to happen during you use the ability or spell.
sets.midcast = {}
	sets.midcast.ws = {

}

-----------------------------------------------------------------------------------
  -- This is the aftercast section.  It is used for things you want to happen after you use the ability or spell (swapping back to idle or engaged sets).
sets.aftercast = {}

-- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)
	sets.aftercast.idle = { 

}

	sets.aftercast.idle.PDT = {


	sets.aftercast.idle.Town = {

}

	sets.aftercast.idle.Weak = {

}	

-- Defense sets
	sets.aftercast.defense = {}
		sets.aftercast.defense.PDT = {

}

		sets.aftercast.defense.MDT = {

}

-- Basic set for if no TP weapon is defined.
	sets.aftercast.engaged = {

}
end

-----------------------------------------------------------------------------------
  -- This is the midcast section.  It is used to designate gear that you want on as the ability or spell is used.
function midcast(spell, act)
	-- This is the jobability section.
	if spell.english == 'Provoke'
		equip (sets.midcast.enmity)
	end

	if spell.english == "Warcry" then
		equip(sets.midcast.enmity)
	end

	-- This is the weaponskill section.
	if spell.skill == 'Hand-to-Hand' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Dagger' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Sword' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Great Sword' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Axe' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Great Axe' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Scythe' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Polearm' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Katana' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Great Katana' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Club' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Staff' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Archery' then
		equip (sets.midcast.ws)
	end
	
	if spell.skill == 'Marksmanship' then
		equip (sets.midcast.ws)
	end
	
	if spell.english == "Savage Blade" then
		equip (sets.midcast.savage)
	end

	-- This is the spell section.
	if spell.skill == 'Enhancing Magic' and not spell.english:startswith('Refresh') then
		equip (sets.midcast.enhancing)
	end

	if spell.skill == 'Enfeebling Magic' then
		equip (sets.midcast.enfeebling)
	end
	
	if spell.skill == 'Ninjutsu' then
		equip (sets.midcast.enfeebling)
	end	

	if spell.english:startswith == 'Refresh' then
		equip (sets.midcast.enhancing)
	end

	if spell.type == "Trust" then
		equip(sets.precast.fc)
	end
end

-----------------------------------------------------------------------------------

	-- This section is the aftercast section that makes it so that after any of the above abilities you get put back into the correct gearset.
	-- You can create tp_mode gearsets for ANY purpose.  Just make sure you label them correctly.  All must be in the sets.aftercast section.  For instance sets.aftercast.dw40.
	-- Don't forget to create a new gearset section defining the gear you want in it if you don't want to use my predefined sets.  Ie create a gearset for sets.aftercast.storetp.
function aftercast(spell)

	if player.status == "Engaged" then
		equip(sets.aftercast.engaged)
	elseif player.status == "Idle" then
		equip(sets.aftercast.idle)
	end
end

-----------------------------------------------------------------------------------

function status_change(new,old)

	if new == 'Idle' then
		equip(sets.aftercast.idle)
	elseif new == 'Resting' then
		equip(sets.aftercast.rest)
	elseif new == 'Engaged' then
		equip(sets.aftercast.engaged)
	end
end

-----------------------------------------------------------------------------------
  -- This is the silence section.  It is used to use an echo drop when silenced.

function buff_change(name,gain)

	if name == "silence" and gain =="True" then
		send_command('@input /item "Echo Drops" <me>')
	end
end