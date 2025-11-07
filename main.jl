# https://juliadynamics.github.io/Agents.jl/stable/tutorial/#Step-2:-the-@agent-command


using Agents

@agent struct Prey(GridAgent{2})
    age::Int32
    living::Bool
end


function agent_step!(agent, model)
    # Animals over a certain age die
    # Should this be encoded as a constant?
    if agent.age > 10
        agent.living = false
    end
end



for (name, type) in zip(fieldnames(Prey), fieldtypes(Prey))
    println(name, "::", type)
end


space = GridSpaceSingle((20, 20); periodic = false, metric = :chebsyshev)

abm = StandardABM(
    Prey, space;
    agent_step!
)

