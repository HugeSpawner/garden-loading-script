local function loadingAnimation(duration)
    local startTime = os.time()
    local endTime = startTime + duration
    local loadingSymbols = {"/", "-", "\\", "|"}
    local index = 1

    print("Growing your garden, please wait...")

    while os.time() < endTime do
        -- Print loading symbol
        io.write("\r" .. "Loading " .. loadingSymbols[index])
        io.flush()
        
        -- Update index for loading symbol
        index = index + 1
        if index > #loadingSymbols then
            index = 1
        end
        
        -- Wait for a short period before updating the symbol
        os.execute("sleep 0.2")  -- Adjust the speed of the loading animation
    end

    print("\rGarden growth complete! 🌱🌼")
end

-- Set the duration for loading (in seconds)
local duration = math.random(240, 300)  -- Random duration between 240 and 300 seconds
loadingAnimation(duration)