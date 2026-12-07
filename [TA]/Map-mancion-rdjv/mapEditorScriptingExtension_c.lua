function thaResourceStarting5()
  local x, y, z = 819.9,-277.3161621094,22
  local sizeX, sizeY, sizeZ = 10, 19.280029296875, 4.50

  water = createWater(
      x, y, z,
      x + sizeX, y, z,
      x, y + sizeY, z,
      x + sizeX, y + sizeY, z
  )
  
  if water then
      setWaterLevel(water, z + sizeZ)
  else
--      outputChatBox("Error creando el agua.", 255, 0, 0)
  end
end
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()), thaResourceStarting5)
------------------------------------------------------------------------------------------------------------
function setLODsClient(lodTbl)
	for model in pairs(lodTbl) do
		engineSetModelLODDistance(model, 300)
	end
end
addEvent("setLODsClient", true)
addEventHandler("setLODsClient", resourceRoot, setLODsClient)