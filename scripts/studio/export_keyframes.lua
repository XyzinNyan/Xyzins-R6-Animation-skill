--[[ Export KeyframeSequences (exact keyframe data) as JSON for toolkit/ref/kfseq.py.
Run in Studio (Edit) via the command bar or Claude's execute_luau. Set the CONFIG block, run, save the returned string as
<name>.json (if it is longer than CHUNK characters, run again with PART = 2, 3, ... and concatenate the pieces).

Sources (any mix):
  ROOTS : instances searched recursively for KeyframeSequences (an AnimSaves folder, a rig model, a folder of rigs)
  IDS   : animation asset ids loaded with KeyframeSequenceProvider:GetKeyframeSequenceAsync (assets you own/can access)
Joints: Motor6Ds of RIG if given (use the rig the animations were made on), else a fresh standard R6.
Only use animations you made or have the rights to.
]]
local CONFIG = {
	ROOTS = { workspace }, -- e.g. { workspace["My Rig"].AnimSaves }
	IDS = {}, -- e.g. { 1234567890 }
	RIG = nil, -- e.g. workspace["My Rig"]
	NAME = "export",
	CHUNK = 180000,
	PART = 1,
}

local HttpService = game:GetService("HttpService")
local KSP = game:GetService("KeyframeSequenceProvider")

local function cf(c)
	return { c:GetComponents() }
end

local function joints(rig)
	local made
	if not rig then
		made = game:GetService("Players"):CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R6)
		rig = made
	end
	local out = {}
	for _, m in rig:GetDescendants() do
		if m:IsA("Motor6D") and m.Part0 and m.Part1 then
			out[m.Name] = { c0 = cf(m.C0), c1 = cf(m.C1), p0 = m.Part0.Name, p1 = m.Part1.Name }
		end
	end
	if made then made:Destroy() end
	return out, rig.Name
end

local function poses(pose, into)
	for _, p in pose:GetChildren() do
		if p:IsA("Pose") then
			into[p.Name] = {
				cf = cf(p.CFrame), w = p.Weight, parent = pose:IsA("Pose") and pose.Name or nil,
				es = p.EasingStyle.Name, ed = p.EasingDirection.Name,
			}
			poses(p, into)
		end
	end
end

local function sequence(ks, name)
	local keys = {}
	for _, k in ks:GetChildren() do
		if k:IsA("Keyframe") then
			local ps, markers = {}, {}
			poses(k, ps)
			for _, mk in k:GetMarkers() do
				table.insert(markers, { name = mk.Name, value = mk.Value })
			end
			table.insert(keys, { t = k.Time, name = k.Name, poses = ps, markers = markers })
		end
	end
	return { name = name or ks.Name, loop = ks.Loop, priority = ks.Priority.Name, keys = keys }
end

local anims, seen = {}, {}
local function collect(root)
	local list = root:IsA("KeyframeSequence") and { root } or root:GetDescendants()
	for _, d in list do
		if d:IsA("KeyframeSequence") and not seen[d] then
			seen[d] = true
			table.insert(anims, sequence(d, d.Name))
		elseif d:IsA("ObjectValue") and d.Name == "AnimSaves" and d.Value then
			collect(d.Value) -- the Animation Editor keeps a rig's saves elsewhere (ServerStorage.RBX_ANIMSAVES) behind this link
		end
	end
end
for _, root in CONFIG.ROOTS do
	collect(root)
end
for _, id in CONFIG.IDS do
	local ok, ks = pcall(KSP.GetKeyframeSequenceAsync, KSP, "rbxassetid://" .. tostring(id))
	if ok and ks then
		table.insert(anims, sequence(ks, tostring(id)))
	else
		warn("could not load " .. tostring(id) .. ": " .. tostring(ks))
	end
end

local j, rigname = joints(CONFIG.RIG)
local s = HttpService:JSONEncode({ rigname = rigname, joints = j, anims = anims })
local parts = math.ceil(#s / CONFIG.CHUNK)
local a = (CONFIG.PART - 1) * CONFIG.CHUNK + 1
return string.format("--%s part %d/%d (%d anims, %d chars)--\n", CONFIG.NAME, CONFIG.PART, parts, #anims, #s) .. s:sub(a, a + CONFIG.CHUNK - 1)
