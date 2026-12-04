fruit_types = {
  list = {
    apple = {
      color = {1,0,0},
      speed = 120,
      name = "Apple"
    },
    orange = {
      color = {1,0.8,0},
      speed = 165,
      cost = 7,
      name = "Orange"
    },
    watermelon = {
      color = {0,1,0},
      size = 35,
      speed = 180,
      score = 2
    },
    cherry = {
      color = {1,0,0.4},
      size = 25,
      speed = 70,
      cost = 10,
      name = "Cherry"
    },
    bombfruit = {
      color = {0.3,0.3,0.3},
      size = 35,
      speed = 280,
      collect = function(fr)
        explosion(fr.x, fr.y)
        --[[
        player.speed = player.speed / 7
        queues:queue({
          func = function(l)
            player.speed = player.speed * 2
          end
        }, 3)
        ]]
      end,
      cost = 6,
      name = "Bombfruit",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "Explodes")
        return old
      end
    },
    banana = {
      color = {1,1,0.4},
      size = 28,
      speed = 140,
      score = 2,
      init = function(fr, frame_one)
        if frame_one then
          fr.x = 0
        end
        fr.rand = (fr.rand or love.math.random(1, 19128))
        fr.timer = 0
      end,
      update = function(fr, dt)
        fr.timer = (fr.timer or 0) + dt
        fr.x = fr.x + 400 * math.cos(fr.timer * 2.2 + fr.rand) * dt
      end,
      draw = function(j)
        love.graphics.draw(sprites["fruits/" .. j.fruit], j.x, j.y, j.timer * 3, j.size / 30, j.size / 30, j.size / 2, j.size / 2)
        return true, false
      end,
      name = "Banana"
    },
    grapes = {
      size = 30,
      speed = 90,
      score = 1,
      collect = function(fr)
        for a = 1, (3 + (game.grape_bonus or 0)) do
          fruit:add({fruit = "grape"}, love.math.random(-wx / 4, wx / 4))
        end
      end,
      cost = 7,
      name = "Grapes",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "Spawns 3 singular Grapes")
        return old
      end
    },
    blueberries = {
      size = 25,
      speed = 200,
      score = 3,
      draw = function(j)
        love.graphics.draw(sprites["fruits/" .. j.fruit], j.x, j.y, j.y / 200, j.size / 20, j.size / 20, j.size / 2, j.size / 2)
        return true, false
      end
    },
    lemon = {
      size = 30,
      speed = 200,
      score = 20,
      collect = function(fr)
        game:get_money(-1)
      end,
      name = "Lemon",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "-1$")
        return old
      end
    },
    lime = {
      size = 30,
      speed = 200,
      score = 0,
      collect = function(fr)
        game:get_money(1)
        game:gain(math.floor(-game.pts / 5))
      end,
      name = "Lime",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "+1$")
        table.insert(old, "Lose 20% of score")
        return old
      end
    },
    pear = {
      size = 35,
      speed = 130,
      score = 2,
      name = "Pear",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "When spawned, comes in a pair")
        return old
      end
    },
    strawberry = {
      size = 30,
      speed = 85,
      score = 1,
      name = "Strawberry",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "Always chosen when choosing a random fruit")
        return old
      end
    },
    pineapple = {
      size = 30,
      speed = 200,
      score = 2,
      collect = function(fr)
        game.temp.pineapple = (game.temp.pineapple or 0) + 1
      end,
      score_mod = function(fr, sc)
        return sc * game.temp.pineapple
      end,
      name = "Pineapple",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "+1 Pineapple Combo")
        table.insert(old, "Multiply final score by combo")
        return old
      end
    },
    grape = {
      size = 25,
      speed = 90,
      score = 1,
      nospawn = true,
      init = function(fr)
        fr.speed = love.math.random(150, 240)
      end,
      draw = function(j)
        love.graphics.draw(sprites["fruits/" .. j.fruit], j.x, j.y, 0, j.size / 20, j.size / 20, j.size / 2, j.size / 2)
        return true, false
      end,
      name = "Grape"
    },
    raspberry = {
      size = 30,
      speed = 80,
      score = 1,
      name = "Raspberry"
      --TODO: raspberry gimmick
    },
    blackberry = {
      size = 30,
      speed = 80,
      score = 5,
      collect = function(fr)
        for a = 1, 2 do
          local rfruit = random_onscreen_fruit_id()--love.math.random(1, #fruit.fruits)
          if fruit.fruits[rfruit] ~= nil and fruit.fruits[rfruit] ~= fr then
            fruit.fruits[rfruit].remove = true
          end
        end
      end,
      name = "Blackberry",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "Remove 2 random onscreen fruits")
        return old
      end
      --TODO: raspberry gimmick
    },
    mango = {
      size = 30,
      speed = 180,
      score = 1,
      collect = function(fr)
        fruit_spawner.multi = fruit_spawner.multi + 1
      end,
      name = "Mango",
      desc = function(fr)
        local old = base_fruit_desc(fr)
        table.insert(old, "+1 Multifruit")
        return old
      end
      --TODO: raspberry gimmick
    },
  }


}


function base_fruit_desc(fr)
  local sc = get_fruit_score(fr.fruit)
  local s = "s"
  if sc == 1 then
    s = ""
  end

  return {
    "+" .. sc .. " point" .. s
  }
end


function fruit_types:random()
  local q = {}
  for a, b in pairs(fruit_types.list) do
    if not b.nospawn then
      table.insert(q, a)
    end
  end
  return q[love.math.random(1, #q)]
end
