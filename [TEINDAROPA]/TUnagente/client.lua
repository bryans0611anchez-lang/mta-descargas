function onClientResourceStartReplaceModels()
	local modelsToReplace = {
		{ -- replace object
			colFile = "obj.col",
			txdFile = "obj.txd",
			dffFile = "obj.dff",
			modelID = 6036,
			alphaTransparency = true,
			filteringEnabled = true,
		},

	}

	for assetID = 1, #modelsToReplace do
		local modelData = modelsToReplace[assetID]
		local modelCol = modelData.colFile
		local modelTxd = modelData.txdFile
		local modelDff = modelData.dffFile
		local modelID = modelData.modelID

		if modelCol then
			local colData = engineLoadCOL(modelCol)

			if colData then
				engineReplaceCOL(colData, modelID)
			end
		end

		if modelTxd then
			local filteringEnabled = modelData.filteringEnabled
			local txdData = engineLoadTXD(modelTxd, filteringEnabled)

			if txdData then
				engineImportTXD(txdData, modelID)
			end
		end

		if modelDff then
			local dffData = engineLoadDFF(modelDff)

			if dffData then
				local alphaTransparency = modelData.alphaTransparency
				
				engineReplaceModel(dffData, modelID, alphaTransparency)
			end
		end
	end
end
engineSetModelLODDistance(6036, 1000) -- aumenta la distancia de visibilidad
addEventHandler("onClientResourceStart", resourceRoot, onClientResourceStartReplaceModels)