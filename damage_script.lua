local tool = script.Parent.Parent
local handle = script.Parent

-- ダメージ量を 200 に変更しました
local damageAmount = 200 

-- クールダウン時間
local debounceTime = 0.5 

local canDamage = true

-- =========================================================
-- 1. ダメージエフェクトを生成する関数
-- (onTouchから呼び出すため、先に定義しておく必要があります)
-- =========================================================
local function createDamageEffect(targetHumanoid)
	local head = targetHumanoid.Parent:FindFirstChild("Head")
	if head then
		-- パーティクル生成のためのインスタンスを作成
		local attachment = Instance.new("Attachment")
		local particleEmitter = Instance.new("ParticleEmitter")
		
		-- 設定を調整
		-- ※適切な画像IDがない場合はデフォルトの点になります
		particleEmitter.Texture = "rbxassetid://243053045" -- サンプルの火花ID
		particleEmitter.Lifetime = NumberRange.new(0.5, 1)
		particleEmitter.Rate = 50
		particleEmitter.Speed = NumberRange.new(5, 10)
		particleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 150, 0))
		
		-- 頭に配置
		attachment.Parent = head
		particleEmitter.Parent = attachment
		
		-- 0.2秒間だけ放出して停止させ、その後削除する
		task.delay(0.2, function()
			particleEmitter.Enabled = false
		end)
		
		-- クリーンアップ
		game:GetService("Debris"):AddItem(attachment, 1.5)
	end
end

-- =========================================================
-- 2. onTouch 関数の本体
-- =========================================================
local function onTouch(otherPart)
	if canDamage then
		local humanoid = otherPart.Parent:FindFirstChildOfClass("Humanoid")
		if humanoid then
			-- 自分自身（ツールを持っている人）にはダメージを与えない判定
			local character = tool.Parent
			if character and character:FindFirstChildOfClass("Humanoid") ~= humanoid then
				canDamage = false
				
				print("ダメージを与えました: " .. damageAmount)
				
				-- Humanoidにダメージを与える
				humanoid:TakeDamage(damageAmount)

				-- ダメージエフェクトを呼び出し
				createDamageEffect(humanoid)
				
				-- クールダウン待ち
				task.wait(debounceTime)
				canDamage = true
			end
		end
	end
end

-- Touchedイベントを接続
handle.Touched:Connect(onTouch)

