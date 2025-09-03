local itemBuffer = {}

RegisterCommand("items", function(src, args)
    MySQL.Async.fetchAll("SELECT * FROM items", {}, function(result)
        if result and #result > 0 then
            local output = {}

            for _, row in pairs(result) do
                local entry = string.format(
                    '["%s"] = {\n  ["name"] = "%s",\n  ["label"] = "%s",\n  ["weight"] = %d,\n  ["type"] = "item",\n  ["image"] = "%s.png",\n  ["unique"] = false,\n  ["useable"] = true,\n  ["shouldClose"] = false,\n  ["combinable"] = nil,\n  ["description"] = ""\n},\n\n',
                    row.name, row.name, row.label, row.weight, row.name
                )
                table.insert(output, entry)
            end

            local fileContent = table.concat(output)
            SaveResourceFile(GetCurrentResourceName(), "data/items.json", fileContent, -1)

            print("^2[Items] Export abgeschlossen – ".. tostring(#result) .." Items gespeichert.^7")
        else
            print("^1[Items] Keine Items in der Datenbank gefunden.^7")
        end
    end)
end)
