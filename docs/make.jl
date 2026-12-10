using Documenter

const SITE = "https://circuitdynamics.github.io/CircuitDynamicsGPU.jl/"

makedocs(;
    sitename="CircuitDynamicsGPU.jl",
    authors="CircuitDynamics.jl contributors",
    modules=Module[],
    remotes=nothing,
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical=SITE * "dev/",
        edit_link=nothing,
        inventory_version="0.1.0",
        repolink="https://github.com/CircuitDynamics/CircuitDynamicsGPU.jl",
    ),
    pages=["Home" => "index.md"],
    checkdocs=:none,
    warnonly=false,
)

write(joinpath(@__DIR__, "build", "sitemap.xml"), """
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>$(SITE)dev/</loc></url>
</urlset>
""")

deploydocs(;
    repo="github.com/CircuitDynamics/CircuitDynamicsGPU.jl.git",
    devbranch="main",
    devurl="dev",
    versions=["stable" => "v^", "v#.#", "dev" => "dev"],
    push_preview=false,
)
