# https://juliadynamics.github.io/Agents.jl/stable/tutorial/#Step-2:-the-@agent-command

using Pkg
Pkg.activate(".")
using Agents
using CairoMakie

@agent struct Prey(GridAgent{2})
    age::Int32
    living::Bool
end

# age!(a::Prey) = a.age++
age!(a::Prey) = a.age+=1

function move(a::Prey)
    
end

function agent_step!(agent, model)
    # Animals over a certain age die
    # Should this be encoded as a constant?
    age!(agent)
    if agent.age > 10
        agent.living = false
        remove_agent!(agent, model)
    end
end

function initialize(; total_agents=10, gridsize=(20, 20))

    space = GridSpaceSingle((20, 20); periodic=false, metric=:chebsyshev)

    abm = StandardABM(
        Prey, space;
        agent_step!
    )

    for _ ∈ 1:10
        add_agent_single!(abm; age=0, living=true)
    end
    abm
end

function visualize(model)
    groupcolor(a) = a.living ? :blue : :red
    groupmarker(a) = a.living ? :circle : :rect

    figure, _ = abmplot(model, agent_color=groupcolor, agent_marker=groupmarker, agent_size=10)
    
    abmvideo("ecosim.mp4", model;
            agent_color = groupcolor,
            agent_marker = groupmarker,
            agent_size = 10,
            framerate=4,
            frames=20,
            title = "EcoSim"
    )

    step!(model, 12)
    
    figure
end


model = initialize()
visualize(model)

