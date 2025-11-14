# https://juliadynamics.github.io/Agents.jl/stable/tutorial/#Step-2:-the-@agent-command

using Pkg
Pkg.activate(".")
using Agents
using CairoMakie
using Random

@agent struct Plant(GridAgent{2})
end

@agent struct Prey(GridAgent{2})
    age::Int32
    living::Bool
    energy::Int32
end

@agent struct Predator(GridAgent{2})
    age::Int32
    living::Bool
end

const lifespan::Dict = Dict([(Prey, 7), (Predator, 5)])

# age!(a::Prey) = a.age++
age!(a::Prey) = a.age+=1

function move(a::Prey)::SVector
    
end

function kill_agent!(agent, model)
    agent.living = false
    remove_agent!(agent, model)
end

chance_of_death(lifespan, current_age) = ((1/lifespan) * current_age) - 0.5

function agent_step!(agent, model)
    # Animals over a certain age die
    # Should this be encoded as a constant?
    age!(agent)
    if rand() < chance_of_death(10, agent.age)
        kill_agent!(agent, model)
    else
        # look
        # move
        randomwalk!(agent, model)
        # reproduce
    end
end

function initialize(; total_agents=40, gridsize=(40, 40))

    space = GridSpaceSingle(gridsize; periodic=false, metric = :chebyshev)

    abm = StandardABM(
        Prey, space;
        agent_step!
    )

    for _ ∈ 1:total_agents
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

