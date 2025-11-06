using Agents

@agent struct SchellingAgent(GridAgent{2})
    age::Int32
    living::Bool
end


for (name, type) in zip(fieldnames(SchellingAgent), fieldtypes(SchellingAgent))
    println(name, "::", type)
end


space = GridSpaceSingle((20, 20); periodic = false, metric = :chebsyshev)




