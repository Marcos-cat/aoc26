local input = io.open("input.txt"):read("a")

local id_counts = {}
for id in string.gmatch(input, "%d+") do
	id = tonumber(id)
	id_counts[id] = (id_counts[id] or 0) + 1
end

local ids = {}
for id, _ in pairs(id_counts) do
	table.insert(ids, id)
end

table.sort(ids, function(a, b)
	return id_counts[a] > id_counts[b]
end)

print(ids[1] * ids[2] * ids[3])
print(ids[#ids] * ids[#ids - 1] * ids[#ids - 2])
