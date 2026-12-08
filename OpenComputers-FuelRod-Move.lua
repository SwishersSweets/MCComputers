local transposer = require("component").transposer

local sourceSide = 4
local targetSide = 1
local targetLabel = "Quad Fuel Rod (Depleted MOX)"
local replaceLabel = "Quad Fuel Rod (MOX)"

local size = transposer.getInventorySize(sourceSide)
local chest = transposer.getInventorySize(targetSide)

if size then
    for slot = 1, size do
        local item = transposer.getStackInSlot(sourceSide, slot)

        if item and item.label == targetLabel then
            local moved = transposer.transferItem(
                sourceSide,
                targetSide,
                item.size,
                slot
            )

            if moved > 0 then
                print("Moved " .. moved .. "x " .. item.label)
            end
        end -- if item
    end -- for local
end -- if size

if chest then
  for slt = 1, chest do
      local fitem = transposer.getStackInSlot(targetSide, slt)

        if fitem and fitem.label == replaceLabel then
            local movd = transposer.transferItem(
                targetSide,
                sourceSide,
                fitem.size,
                slt
            )
        
            if movd > 0 then
                print("Moved " .. movd .. "x " .. fitem.label)
                return 1
              else
              return 0
            end
        end
    end
end