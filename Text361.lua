repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local lp = Players.LocalPlayer

--------------------------------------------------
-- Detectar Knife
--------------------------------------------------
local function HasKnife(plr)
    local c = plr.Character
    if c and c:FindFirstChild("Gun") then
        return true
    end

    local bp = plr:FindFirstChild("Backpack")
    if bp and bp:FindFirstChild("Gun") then
        return true
    end

    return false
end

--------------------------------------------------
-- FLING ORIGINAL (SIN GUI)
--------------------------------------------------
local function SkidFling(TargetPlayer)

    local Player = lp
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart

    local TCharacter = TargetPlayer.Character
    if not (Character and Humanoid and RootPart and TCharacter) then return end

    local THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
    local TRootPart = THumanoid and THumanoid.RootPart
    local THead = TCharacter:FindFirstChild("Head")

    if not TRootPart then return end

    -- guardar posición
    if RootPart.Velocity.Magnitude < 50 then
        getgenv().OldPos = RootPart.CFrame
    end

    --------------------------------------------------
    -- FUNCIÓN REAL DEL FLING
    --------------------------------------------------
    local function FPos(BasePart, Pos, Ang)
        RootPart.CFrame =
            CFrame.new(BasePart.Position) * Pos * Ang

        Character:SetPrimaryPartCFrame(
            CFrame.new(BasePart.Position) * Pos * Ang
        )

        -- 🔥 NUMEROS ORIGINALES
        RootPart.Velocity = Vector3.new(
            90000000,
            900000000,
            90000000
        )

        RootPart.RotVelocity = Vector3.new(
            900000000,
            900000000,
            900000000
        )
    end

    local function SFBasePart(BasePart)
        local TimeToWait = 2
        local Time = tick()
        local Angle = 0

        repeat
            Angle += 100

            FPos(BasePart,
                CFrame.new(0,1.5,0),
                CFrame.Angles(math.rad(Angle),0,0))
            task.wait()

            FPos(BasePart,
                CFrame.new(0,-1.5,0),
                CFrame.Angles(math.rad(Angle),0,0))
            task.wait()

            FPos(BasePart,
                CFrame.new(2.25,1.5,-2.25),
                CFrame.Angles(math.rad(Angle),0,0))
            task.wait()

            FPos(BasePart,
                CFrame.new(-2.25,-1.5,2.25),
                CFrame.Angles(math.rad(Angle),0,0))
            task.wait()

        until (tick() > Time + TimeToWait)
    end

    workspace.FallenPartsDestroyHeight = 0/0

    local BV = Instance.new("BodyVelocity")
    BV.Name = "EpixVel"
    BV.Parent = RootPart
    BV.Velocity = Vector3.new(
        900000000,
        900000000,
        900000000
    )
    BV.MaxForce = Vector3.new(1/0,1/0,1/0)

    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,false)

    if THead then
        SFBasePart(THead)
    else
        SFBasePart(TRootPart)
    end

    BV:Destroy()
    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,true)

    --------------------------------------------------
    -- RESTAURAR PERSONAJE (PARTE CLAVE)
    --------------------------------------------------
    repeat
        RootPart.CFrame = getgenv().OldPos * CFrame.new(0,0.5,0)
        Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0,0.5,0))
        Humanoid:ChangeState("GettingUp")

        for _,v in pairs(Character:GetChildren()) do
            if v:IsA("BasePart") then
                v.Velocity = Vector3.new()
                v.RotVelocity = Vector3.new()
            end
        end

        task.wait()
    until (RootPart.Position - getgenv().OldPos.Position).Magnitude < 25
end

--------------------------------------------------
-- SOLO FLING AL QUE TENGA KNIFE
--------------------------------------------------
for _,plr in ipairs(Players:GetPlayers()) do
    if plr ~= lp and HasKnife(plr) then
        SkidFling(plr)
    end
end
