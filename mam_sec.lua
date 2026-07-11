local obf_stringchar = string.char
local obf_stringbyte = string.byte
local obf_stringsub = string.sub
local obf_bitlib = bit32 or bit
local obf_XOR = obf_bitlib.bxor
local obf_tableconcat = table.concat
local obf_tableinsert = table.insert
local function LUAOBFUSACTOR_DECRYPT_STR_0(LUAOBFUSACTOR_STR, LUAOBFUSACTOR_KEY)
	local result = {}
	for i = 1, #LUAOBFUSACTOR_STR do
		obf_tableinsert(
			result,
			obf_stringchar(
				obf_XOR(
					obf_stringbyte(obf_stringsub(LUAOBFUSACTOR_STR, i, i + 1)),
					obf_stringbyte(
						obf_stringsub(LUAOBFUSACTOR_KEY, 1 + (i % #LUAOBFUSACTOR_KEY), 1 + (i % #LUAOBFUSACTOR_KEY) + 1)
					)
				) % 256
			)
		)
	end
	return obf_tableconcat(result)
end
local v0 = game:GetService(LUAOBFUSACTOR_DECRYPT_STR_0("\46\203\85\105\17\171\203", "\116\126\167\52\16\116\217\184"))
local v1 = game:GetService(
	LUAOBFUSACTOR_DECRYPT_STR_0("\27\51\133\166\48\76\216\59\52\179\177\11\84\193\45\37", "\168\78\64\224\212\121\34")
)
local v2 = v0.LocalPlayer
local v3 = workspace
	:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\218\173\244\246\81\59", "\103\142\197\157\152\54\72"))
	:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\6\76\92\79\44\36\82\86", "\88\69\62\37\60"))
local v4 = 1000000
local v5 = 1610
local v6 = 0.5
local v7 = false
local v8 = {}
local v9 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\221\196\0\93\91\11\227\251\206", "\164\142\167\114\56\62\101"))
v9.Name = LUAOBFUSACTOR_DECRYPT_STR_0("\206\87\221\171\51\236\73\225\139\23", "\71\141\37\164\216")
v9.ResetOnSpawn = false
v9.Parent = v2:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\205\7\211\255\52\201\218\30\219", "\187\157\107\178\134\81"))
local v13 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\216\62\171\53\11", "\198\158\76\202\88\110\226\166"))
v13.Size = UDim2.new(0, 200, 0, 200)
v13.Position = UDim2.new(0, 20, 0.2, 0)
v13.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
v13.BorderSizePixel = 0
v13.Parent = v9
local v19 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\246\38\161\248\216\205\10\144", "\170\163\111\226\151"))
v19.CornerRadius = UDim.new(0, 8)
v19.Parent = v13
local v22 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\55\34\179\53\75", "\73\113\80\210\88\46\87"))
v22.Size = UDim2.new(1, 0, 0, 40)
v22.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
v22.BorderSizePixel = 0
v22.Parent = v13
local v27 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\180\5\238\29\245\143\41\223", "\135\225\76\173\114"))
v27.CornerRadius = UDim.new(0, 8)
v27.Parent = v22
local v30 =
	Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\46\232\160\164\128\188\165\31\225", "\199\122\141\216\208\204\221"))
v30.Size = UDim2.new(1, -40, 1, 0)
v30.Position = UDim2.new(0, 10, 0, 0)
v30.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\237\157\51\226\97\229\185\220\28\176\93\197\157", "\150\205\189\112\144\24")
v30.TextColor3 = Color3.fromRGB(255, 255, 255)
v30.BackgroundTransparency = 1
v30.Font = Enum.Font.GothamBold
v30.TextXAlignment = Enum.TextXAlignment.Left
v30.Parent = v22
local function v41(v73, v74, v75)
	local v76 = 0
	local v77
	local v78
	while true do
		if v76 == 2 then
			v77.Parent = v13
			v78 = Instance.new(
				LUAOBFUSACTOR_DECRYPT_STR_0("\16\173\156\67\22\134\20\2", "\112\69\228\223\44\100\232\113")
			)
			v78.CornerRadius = UDim.new(0, 6)
			v78.Parent = v77
			v76 = 3
		end
		if v76 == 0 then
			v77 = Instance.new(
				LUAOBFUSACTOR_DECRYPT_STR_0("\224\26\31\199\148\105\146\192\16\9", "\230\180\127\103\179\214\28")
			)
			v77.Size = UDim2.new(1, -20, 0, 35)
			v77.Position = UDim2.new(0, 10, 0, v75)
			v77.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
			v76 = 1
		end
		if v76 == 3 then
			return v77
		end
		if 1 == v76 then
			v77.TextColor3 = Color3.fromRGB(255, 255, 255)
			v77.Font = Enum.Font.Gotham
			v77.Text = v74
			v77.BorderSizePixel = 0
			v76 = 2
		end
	end
end
local v42 = v41(
	LUAOBFUSACTOR_DECRYPT_STR_0("\184\10\88\65\232\68", "\128\236\101\63\38\132\33"),
	LUAOBFUSACTOR_DECRYPT_STR_0("\137\154\33\30\246\196\233\138", "\175\204\201\113\36\214\139"),
	50
)
local v43 = v41(
	LUAOBFUSACTOR_DECRYPT_STR_0("\115\252", "\100\39\172\85\188"),
	LUAOBFUSACTOR_DECRYPT_STR_0("\153\72\249\168\58\170\112\188\147\39", "\83\205\24\217\224"),
	90
)
local v44 = v41(
	LUAOBFUSACTOR_DECRYPT_STR_0("\213\192\193\49", "\93\134\165\173"),
	LUAOBFUSACTOR_DECRYPT_STR_0("\141\247\205\206\122\239\190\114", "\30\222\146\161\162\90\174\210"),
	130
)
local v45 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\209\75\104\30\199\91\100\30\234\64", "\106\133\46\16"))
v45.Size = UDim2.new(0, 40, 0, 40)
v45.Position = UDim2.new(1, -40, 0, 0)
v45.Text = "-"
v45.TextColor3 = Color3.fromRGB(255, 255, 255)
v45.BackgroundTransparency = 1
v45.Font = Enum.Font.GothamBold
v45.Parent = v22
local v42 = Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\108\37\107\232\120\85\76\52\124\242", "\32\56\64\19\156\58"))
v42.Size = UDim2.new(1, -20, 0, 40)
v42.Position = UDim2.new(0, 10, 0, 40)
v42.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\127\251\213\12\26\221\166\124", "\224\58\168\133\54\58\146")
v42.Parent = v13
local v43 =
	Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\109\83\83\233\87\147\147\31\86\88", "\107\57\54\43\157\21\230\231"))
v43.Size = UDim2.new(1, -20, 0, 40)
v43.Position = UDim2.new(0, 10, 0, 85)
v43.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\239\187\81\221\176\219\199\222\152\5", "\175\187\235\113\149\217\188")
v43.Parent = v13
local v61 = false
local v62, v63
local v44 =
	Instance.new(LUAOBFUSACTOR_DECRYPT_STR_0("\8\170\153\88\193\108\108\40\160\143", "\24\92\207\225\44\131\25"))
v44.Size = UDim2.new(1, -20, 0, 40)
v44.Position = UDim2.new(0, 10, 0, 130)
v44.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\120\214\180\64\91\92\71\223", "\29\43\179\216\44\123")
v44.Parent = v13
v22.InputBegan:Connect(function(v79)
	if v79.UserInputType == Enum.UserInputType.MouseButton1 then
		local v100 = 0
		while true do
			if 1 == v100 then
				v63 = v13.Position
				break
			end
			if v100 == 0 then
				v61 = true
				v62 = v79.Position
				v100 = 1
			end
		end
	end
end)
v1.InputChanged:Connect(function(v80)
	if v61 and (v80.UserInputType == Enum.UserInputType.MouseMovement) then
		local v101 = 0
		local v102
		while true do
			if v101 == 0 then
				v102 = v80.Position - v62
				v13.Position = UDim2.new(v63.X.Scale, v63.X.Offset + v102.X, v63.Y.Scale, v63.Y.Offset + v102.Y)
				break
			end
		end
	end
end)
v1.InputEnded:Connect(function(v81)
	if v81.UserInputType == Enum.UserInputType.MouseButton1 then
		v61 = false
	end
end)
local v68 = false
v45.MouseButton1Click:Connect(function()
	local v82 = 0
	while true do
		if v82 == 1 then
			v45.Text = (v68 and "+") or "-"
			break
		end
		if v82 == 0 then
			v68 = not v68
			for v121, v122 in ipairs(v13:GetChildren()) do
				if v122 ~= v22 then
					v122.Visible = not v68
				end
			end
			v82 = 1
		end
	end
end)
local function v69(v83)
	if v83 >= 1000000 then
		return string.format(LUAOBFUSACTOR_DECRYPT_STR_0("\248\151\113\74\176\208\44", "\44\221\185\64"), v83 / 1000000)
	elseif v83 >= 1000 then
		return string.format(LUAOBFUSACTOR_DECRYPT_STR_0("\68\169\25\89\120", "\19\97\135\40\63"), v83 / 1000)
	else
		return tostring(v83)
	end
end
local function v70()
	local v84 = 0
	local v85
	while true do
		if v84 == 0 then
			v8 = {}
			v85 = {
				workspace
					:WaitForChild(LUAOBFUSACTOR_DECRYPT_STR_0("\154\84\58\53\40\34", "\81\206\60\83\91\79"))
					:WaitForChild(
						LUAOBFUSACTOR_DECRYPT_STR_0("\109\185\201\97\59\194\65\183", "\196\46\203\176\18\79\163\45")
					),
				workspace:FindFirstChild(
					LUAOBFUSACTOR_DECRYPT_STR_0(
						"\156\48\113\14\52\254\235\155\48\103\13\48\250\227\171",
						"\143\216\66\30\126\68\155"
					)
				),
			}
			v84 = 1
		end
		if v84 == 1 then
			for v123, v124 in ipairs(v85) do
				if v124 then
					for v156, v157 in ipairs(v124:GetDescendants()) do
						if
							v157:IsA(
								LUAOBFUSACTOR_DECRYPT_STR_0(
									"\135\205\30\195\245\162\197\245",
									"\129\202\168\109\171\165\195\183"
								)
							)
						then
							local v162 = 0
							local v163
							local v164
							while true do
								if v162 == 1 then
									if
										(
											typeof(v163)
											== LUAOBFUSACTOR_DECRYPT_STR_0(
												"\44\77\58\218\219\6",
												"\134\66\56\87\184\190\116"
											)
										) and (v163 >= v4)
									then
										if
											(
												typeof(v164)
												== LUAOBFUSACTOR_DECRYPT_STR_0(
													"\50\36\4\185\28\249",
													"\85\92\81\105\219\121\139\65"
												)
											) and (v164 <= v5)
										then
											table.insert(
												v8,
												{
													[LUAOBFUSACTOR_DECRYPT_STR_0(
														"\237\178\66\81",
														"\191\157\211\48\37\28"
													)] = v157,
													[LUAOBFUSACTOR_DECRYPT_STR_0(
														"\201\30\248\9\63",
														"\90\191\127\148\124"
													)] = v163,
													[LUAOBFUSACTOR_DECRYPT_STR_0(
														"\111\130\39\16\112\147",
														"\119\24\231\78"
													)] = v164,
												}
											)
										end
									end
									break
								end
								if 0 == v162 then
									v163 = v157:GetAttribute(
										LUAOBFUSACTOR_DECRYPT_STR_0("\180\44\169\95\217", "\113\226\77\197\42\188\32")
									)
									v164 = v157:GetAttribute(
										LUAOBFUSACTOR_DECRYPT_STR_0("\13\19\253\178\50\2\223\178", "\213\90\118\148")
									)
									v162 = 1
								end
							end
						end
					end
				end
			end
			table.sort(v8, function(v125, v126)
				return v125.value > v126.value
			end)
			break
		end
	end
end
local function v71()
	for v92, v93 in ipairs(v8) do
		local v94 = v93.part
		if
			v94
			and not v94:FindFirstChild(
				LUAOBFUSACTOR_DECRYPT_STR_0("\120\60\173\69\89\90\34\145\101\125", "\45\59\78\212\54")
			)
		then
			local v115 = 0
			local v116
			local v117
			local v118
			local v119
			while true do
				if v115 == 3 then
					v117.TextScaled = true
					v117.Font = Enum.Font.SourceSansBold
					v118 = Instance.new(
						LUAOBFUSACTOR_DECRYPT_STR_0("\37\127\176\159\148\33\166\245", "\144\112\54\227\235\230\78\205")
					)
					v115 = 4
				end
				if v115 == 2 then
					v117 = Instance.new(
						LUAOBFUSACTOR_DECRYPT_STR_0("\135\45\23\232\252\90\177\45\3", "\59\211\72\111\156\176")
					)
					v117.Size = UDim2.new(1, 0, 1, 0)
					v117.BackgroundTransparency = 1
					v115 = 3
				end
				if v115 == 5 then
					v119 = v93.value
					if v119 >= 100000000 then
						v117.TextColor3 = Color3.fromRGB(255, 205, 0)
					elseif v119 >= 50000000 then
						v117.TextColor3 = Color3.fromRGB(255, 0, 0)
					elseif v119 >= 10000000 then
						v117.TextColor3 = Color3.fromRGB(153, 51, 255)
					elseif v119 >= 5000000 then
						v117.TextColor3 = Color3.fromRGB(51, 51, 255)
					else
						v117.TextColor3 = Color3.fromRGB(255, 255, 255)
					end
					v117.Text = string.format("$%s\n%s kg", v69(v93.value), tostring(v93.weight or 0))
					v115 = 6
				end
				if v115 == 4 then
					v118.Thickness = 1
					v118.Color = Color3.fromRGB(0, 0, 0)
					v118.Parent = v117
					v115 = 5
				end
				if v115 == 0 then
					v116 = Instance.new(
						LUAOBFUSACTOR_DECRYPT_STR_0("\108\142\239\33\76\136\226\63\74\160\246\36", "\77\46\231\131")
					)
					v116.Name = LUAOBFUSACTOR_DECRYPT_STR_0("\153\70\175\83\174\85\186\101\137\100", "\32\218\52\214")
					v116.Size = UDim2.new(0, 200, 0, 60)
					v115 = 1
				end
				if v115 == 6 then
					v117.Parent = v116
					break
				end
				if v115 == 1 then
					v116.StudsOffset = Vector3.new(0, 3, 0)
					v116.AlwaysOnTop = true
					v116.Parent = v94
					v115 = 2
				end
			end
		end
	end
end
local function v72()
	for v95, v96 in ipairs(v3:GetDescendants()) do
		local v97 = 0
		local v98
		while true do
			if v97 == 0 then
				v98 = v96:FindFirstChild(
					LUAOBFUSACTOR_DECRYPT_STR_0("\109\5\40\187\229\177\73\127\125\39", "\58\46\119\81\200\145\208\37")
				)
				if v98 then
					v98:Destroy()
				end
				break
			end
		end
	end
end
v42.MouseButton1Click:Connect(function()
	local v86 = 0
	while true do
		if v86 == 0 then
			v7 = not v7
			if v7 then
				local v130 = 0
				while true do
					if v130 == 0 then
						v42.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\14\191\0\246\233\146\24", "\86\75\236\80\204\201\221")
						v70()
						v130 = 1
					end
					if 1 == v130 then
						v71()
						break
					end
				end
			else
				local v131 = 0
				while true do
					if v131 == 0 then
						v42.Text = LUAOBFUSACTOR_DECRYPT_STR_0("\87\114\71\223\190\164\84\103", "\235\18\33\23\229\158")
						v72()
						break
					end
				end
			end
			break
		end
	end
end)
v43.MouseButton1Click:Connect(function()
	local v87 = 0
	local v88
	while true do
		if v87 == 1 then
			if v88 and v88.part then
				local v132 = 0
				local v133
				local v134
				while true do
					if v132 == 1 then
						if v134 then
							v134.CFrame = CFrame.new(v88.part.Position + Vector3.new(0, 4, 0))
						end
						break
					end
					if v132 == 0 then
						v133 = v2.Character
						v134 = v133
							and v133:FindFirstChild(
								LUAOBFUSACTOR_DECRYPT_STR_0(
									"\120\175\204\186\94\181\200\191\98\181\206\175\96\187\211\175",
									"\219\48\218\161"
								)
							)
						v132 = 1
					end
				end
			else
				warn(
					LUAOBFUSACTOR_DECRYPT_STR_0(
						"\202\126\60\74\201\86\243\240\112\112\90\155\73\239\241\127\120\9\214\78\244\231\121\117\71\220\15\244\236\116\60\74\201\70\244\225\99\117\72\154",
						"\128\132\17\28\41\187\47"
					)
				)
			end
			break
		end
		if v87 == 0 then
			v70()
			v88 = v8[1]
			v87 = 1
		end
	end
end)
task.spawn(function()
	while true do
		local v99 = 0
		while true do
			if 0 == v99 then
				if v7 then
					local v155 = 0
					while true do
						if v155 == 0 then
							v70()
							v71()
							break
						end
					end
				end
				task.wait(v6)
				break
			end
		end
	end
end)
v44.MouseButton1Click:Connect(function()
	local v89 = 0
	local v90
	local v91
	while true do
		if 1 == v89 then
			if v91 then
				local v135 = 0
				local v136
				local v137
				while true do
					if v135 == 1 then
						task.wait(0.5)
						v137 = v91:FindFirstChild(
							LUAOBFUSACTOR_DECRYPT_STR_0("\50\55\10\54\111\4\35\19\63\78\21", "\61\97\82\102\90")
						)
						v135 = 2
					end
					if 2 == v135 then
						if v137 then
							v137:FireServer(LUAOBFUSACTOR_DECRYPT_STR_0("\173\34\167", "\105\204\78\203\43\167\55\126"))
						end
						break
					end
					if v135 == 0 then
						v136 = v91:FindFirstChild(
							LUAOBFUSACTOR_DECRYPT_STR_0("\130\165\11\17\30\1", "\49\197\202\67\126\115\100\167")
						)
						if v136 then
							v136:FireServer(LUAOBFUSACTOR_DECRYPT_STR_0("\36\94\211\37", "\62\87\59\191\73\224\54"))
						end
						v135 = 1
					end
				end
			else
				warn(
					LUAOBFUSACTOR_DECRYPT_STR_0(
						"\196\13\239\197\227\66\244\198\243\66\252\192\233\6\186\251\226\15\245\221\226\17\186\207\232\14\254\204\245\67",
						"\169\135\98\154"
					)
				)
			end
			break
		end
		if v89 == 0 then
			v90 = game:GetService(
				LUAOBFUSACTOR_DECRYPT_STR_0(
					"\249\114\52\88\244\48\201\223\114\32\103\233\60\218\202\112\33",
					"\168\171\23\68\52\157\83"
				)
			)
			v91 = v90:FindFirstChild(
				LUAOBFUSACTOR_DECRYPT_STR_0("\198\116\248\162\49\40\148", "\231\148\17\149\205\69\77")
			)
			v89 = 1
		end
	end
end)
