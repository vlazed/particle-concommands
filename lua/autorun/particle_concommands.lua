if SERVER then
	return
end

local shouldSimulate = true

---@class Entity
local ENT = FindMetaTable("Entity")

local PARTICLE = FindMetaTable("CNewParticleEffect")

---Settled on a set rather than an array. While it's slow to iterate over,
---I don't expect this to be called every tick
---@type {[CNewParticleEffect]: true}
local particleSet = {}

PARTICLE.particleconcommands_SE = PARTICLE.particleconcommands_SE or PARTICLE.StopEmission
function PARTICLE:StopEmission(...)
	particleSet[self] = nil

	return self:particleconcommands_SE(...)
end

PARTICLE.particleconcommands_SEAI = PARTICLE.particleconcommands_SEAI or PARTICLE.StopEmissionAndDestroyImmediately
function PARTICLE:StopEmissionAndDestroyImmediately(...)
	particleSet[self] = nil

	return self:particleconcommands_SEAI(...)
end

---@type fun(self: Entity): CNewParticleEffect
ENT.particleconcommands_CreateParticleEffect = ENT.particleconcommands_CreateParticleEffect or ENT.CreateParticleEffect

local function cleanup()
	local invalidParticles = {}

	for particle, _ in pairs(particleSet) do
		if particle:IsValid() then
			table.insert(invalidParticles, particle)
		end
	end

	for _, particle in ipairs(invalidParticles) do
		particleSet[particle] = nil
	end
end

---TODO: Figure out how to automatically patch memory leak (`particleSet` piling up with NULLs) when particle systems stop themselves
--- - Ideally, particles that stop should provide callback to remove itself from `particleSet`
--- - Use timer? This one will iterate over `particleSet`. I can control how often this can happens. However, it seems to glitch out particles and make them float
--- - Detours? Couldn't figure out how to make that work (i.e. can't detour StopParticleEmission for a single entity)
-- timer.Remove("particleconcommands_cleanup")
-- timer.Create("particleconcommands_cleanup", 30, -1, cleanup)

---@param ... unknown
---@return CNewParticleEffect|nil
function ENT:CreateParticleEffect(...)
	if not shouldSimulate then
		return
	end
	---Why hook onto this instead of `OnEntityCreated`?
	---`OnEntityCreated`/`EntityRemoved` cannot detect `CNewParticleEffect`

	---@type CNewParticleEffect
	local particle = self:particleconcommands_CreateParticleEffect(...)

	particleSet[particle] = true
	self:CallOnRemove("particleconcommands_cleanup" .. tostring(particle), function(ent, ...)
		particleSet[particle] = nil
		cleanup()
	end)

	return particle
end

local function setShouldSimulate(state)
	local invalidParticles = {}

	for particle, _ in pairs(particleSet) do
		if particle:IsValid() then
			particle:SetShouldSimulate(state)
		else
			table.insert(invalidParticles, particle)
		end
	end

	for _, particle in ipairs(invalidParticles) do
		particleSet[particle] = nil
	end
end

concommand.Add("particle_simulate", function(ply, cmd, args, argStr)
	shouldSimulate = true
	setShouldSimulate(shouldSimulate)
end, nil, "Unpauses all particle system simulation")

concommand.Add("particle_pause", function(ply, cmd, args, argStr)
	shouldSimulate = false
	setShouldSimulate(shouldSimulate)
end, nil, "Pauses all particle systems simulations and prevents new particles from spawning")

concommand.Add("particle_cleanup", function(ply, cmd, args, argStr)
	cleanup()
end, nil, "Clean up the particle table for the pausing system")

concommand.Add("particle_status", function(ply, cmd, args, argStr)
	print("particle set")
	PrintTable(particleSet)
end, nil, "Print all particles controlled by this pausing system")
