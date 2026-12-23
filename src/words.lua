-- The words of the pause menu's rows, by language, as in obsidian.json (tests/run.lua keeps the labels and
-- the choices in step with it). The infos are shorter here, for the line under the rows.
-- The game's Chinese font holds only the characters the game uses, so a word here may need another one
-- (尘, 灰 and 飘 are missing, for example). The Cyrillic one holds the whole alphabet.

-- The game calls Simplified Chinese "chs", and Obsidian API looks words up by the game's name for a language.
local function words(t)
	t.chs = t["zh-CN"]
	return t
end

return {
	dust = {
		label = words({
			["en"] = "Screen dust",
			["pt-BR"] = "Poeira na tela",
			["zh-CN"] = "屏幕微粒",
			["fr"] = "Poussière à l'écran",
			["es"] = "Polvo en pantalla",
			["ru"] = "Пыль на экране",
		}),
		info = words({
			["en"] = "The layer of dust that drifts across the picture on most planets.",
			["pt-BR"] = "A camada de poeira que passa pela imagem na maioria dos planetas.",
			["zh-CN"] = "在大多数星球上飞过画面的微粒层。",
			["fr"] = "La couche de poussière qui traverse l'image sur la plupart des planètes.",
			["es"] = "La capa de polvo que cruza la imagen en la mayoría de los planetas.",
			["ru"] = "Слой пыли, который проплывает по изображению на большинстве планет.",
		}),
	},
	desert_ambient = {
		label = words({
			["en"] = "Desert ambient light",
			["pt-BR"] = "Luz ambiente no deserto",
			["zh-CN"] = "沙漠环境光",
			["fr"] = "Lumière ambiante dans le désert",
			["es"] = "Luz ambiental en el desierto",
			["ru"] = "Рассеянный свет в пустыне",
		}),
		info = words({
			["en"] = "Ambient light in missions on desert planets, except at night, where the bright sand makes the picture too bright.",
			["pt-BR"] = "Luz ambiente em missões em planetas desérticos, exceto à noite, onde a areia clara deixa a imagem brilhante demais.",
			["zh-CN"] = "沙漠星球任务中的环境光（夜间除外），明亮的沙子会让画面过亮。",
			["fr"] = "Lumière ambiante dans les missions sur les planètes désertiques, sauf la nuit, où le sable clair rend l'image trop lumineuse.",
			["es"] = "Luz ambiental en las misiones de los planetas desérticos, excepto de noche, donde la arena clara hace que la imagen brille demasiado.",
			["ru"] = "Рассеянный свет в заданиях на пустынных планетах, кроме ночных, где светлый песок делает изображение слишком ярким.",
		}),
	},
	ao = {
		label = words({
			["en"] = "Ambient occlusion",
			["pt-BR"] = "Oclusão de ambiente",
			["zh-CN"] = "环境光遮蔽",
			["fr"] = "Occlusion ambiante",
			["es"] = "Oclusión ambiental",
			["ru"] = "Затенение в углах",
		}),
		info = words({
			["en"] = "Darkens the light where surfaces meet, such as at the foot of walls and under rocks.",
			["pt-BR"] = "Escurece a luz onde as superfícies se encontram, como no pé das paredes e embaixo de rochas.",
			["zh-CN"] = "使表面相接处的光线变暗，例如墙脚和岩石下方。",
			["fr"] = "Assombrit la lumière là où les surfaces se rejoignent, comme au pied des murs et sous les rochers.",
			["es"] = "Oscurece la luz donde se juntan las superficies, como al pie de los muros y bajo las rocas.",
			["ru"] = "Затемняет свет там, где сходятся поверхности: у основания стен и под камнями.",
		}),
		choices = {
			{ id = "off", label = words({
				["en"] = "Off",
				["pt-BR"] = "Desligado",
				["zh-CN"] = "关",
				["fr"] = "Désactivé",
				["es"] = "Desactivado",
				["ru"] = "Выкл.",
			}) },
			{ id = "subtle", label = words({
				["en"] = "Subtle",
				["pt-BR"] = "Sutil",
				["zh-CN"] = "轻微",
				["fr"] = "Subtil",
				["es"] = "Sutil",
				["ru"] = "Слабо",
			}) },
			{ id = "strong", label = words({
				["en"] = "Strong",
				["pt-BR"] = "Forte",
				["zh-CN"] = "强",
				["fr"] = "Fort",
				["es"] = "Fuerte",
				["ru"] = "Сильно",
			}) },
		},
	},
	ao_light = {
		label = words({
			["en"] = "Ambient occlusion affects",
			["pt-BR"] = "A oclusão de ambiente afeta",
			["zh-CN"] = "环境光遮蔽作用于",
			["fr"] = "L'occlusion ambiante agit sur",
			["es"] = "La oclusión ambiental afecta a",
			["ru"] = "Затенение в углах действует на",
		}),
		info = words({
			["en"] = "Ambient light shows mostly in shade. All daylight darkens sunlight too.",
			["pt-BR"] = "Luz ambiente aparece mais na sombra. Toda a luz do dia escurece também a luz do sol.",
			["zh-CN"] = "“环境光”主要在阴影中可见。“全部日光”也会使阳光变暗。",
			["fr"] = "Lumière ambiante se voit surtout à l'ombre. Toute la lumière du jour assombrit aussi la lumière du soleil.",
			["es"] = "Luz ambiental se nota sobre todo a la sombra. Toda la luz del día oscurece también la luz del sol.",
			["ru"] = "«Рассеянный свет» заметен в основном в тени. «Весь дневной свет» затемняет и свет солнца.",
		}),
		choices = {
			{ id = "ambient", label = words({
				["en"] = "Ambient light",
				["pt-BR"] = "Luz ambiente",
				["zh-CN"] = "环境光",
				["fr"] = "Lumière ambiante",
				["es"] = "Luz ambiental",
				["ru"] = "Рассеянный свет",
			}) },
			{ id = "all", label = words({
				["en"] = "All daylight",
				["pt-BR"] = "Toda a luz do dia",
				["zh-CN"] = "全部日光",
				["fr"] = "Toute la lumière du jour",
				["es"] = "Toda la luz del día",
				["ru"] = "Весь дневной свет",
			}) },
		},
	},
	detail = {
		label = words({
			["en"] = "Model detail distance",
			["pt-BR"] = "Distância de detalhe dos modelos",
			["zh-CN"] = "模型细节距离",
			["fr"] = "Distance de détail des modèles",
			["es"] = "Distancia de detalle de los modelos",
			["ru"] = "Дальность детализации моделей",
		}),
		info = words({
			["en"] = "How far from the camera models keep their most detailed version.",
			["pt-BR"] = "Até que distância da câmera os modelos mantêm a versão mais detalhada.",
			["zh-CN"] = "模型在距镜头多远以内保持最精细的版本。",
			["fr"] = "Jusqu'à quelle distance de la caméra les modèles gardent la version la plus détaillée.",
			["es"] = "Hasta qué distancia de la cámara conservan los modelos la versión más detallada.",
			["ru"] = "На каком расстоянии от камеры модели сохраняют самую подробную версию.",
		}),
		choices = {
			{ id = "game", label = words({
				["en"] = "Default",
				["pt-BR"] = "Padrão",
				["zh-CN"] = "默认",
				["fr"] = "Par défaut",
				["es"] = "Predeterminado",
				["ru"] = "По умолчанию",
			}) },
			{ id = "x2", label = words({
				["en"] = "2x",
				["pt-BR"] = "2x",
				["zh-CN"] = "2x",
				["fr"] = "2x",
				["es"] = "2x",
				["ru"] = "2x",
			}) },
			{ id = "x4", label = words({
				["en"] = "4x",
				["pt-BR"] = "4x",
				["zh-CN"] = "4x",
				["fr"] = "4x",
				["es"] = "4x",
				["ru"] = "4x",
			}) },
		},
	},
}
