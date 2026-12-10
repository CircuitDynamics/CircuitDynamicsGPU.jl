# CircuitDynamicsGPU.jl

CircuitDynamicsGPU.jl simulates existing CircuitDynamics netlists and model assemblies on GPUs. Element adapters lower the original charge/flux laws into a fixed-size scalar representation, and topology adapters select graph-local or general MNA execution through KernelAbstractions. Metal and CUDA are optional package extensions; a CPU backend runs the same generated code.

## Installation

Julia 1.11 or newer is required. Version 0.1 is not yet registered; install it from the CircuitDynamics.jl repository:

```julia
using Pkg
Pkg.add(url="https://github.com/CircuitDynamics/CircuitDynamics.jl", subdir="lib/RFNetworks")
Pkg.add(url="https://github.com/CircuitDynamics/CircuitDynamics.jl")
Pkg.add(url="https://github.com/CircuitDynamics/CircuitDynamics.jl", subdir="helpers/CircuitDynamicsGPU")
Pkg.add("Metal")  # Apple Silicon; use CUDA for an NVIDIA GPU
```

Add the packages in dependency order: RFNetworks, CircuitDynamics, then CircuitDynamicsGPU, plus Metal or CUDA for a GPU backend.

## Example

```julia
using CircuitDynamics, CircuitDynamicsGPU, Metal

circuit = parse_netlist("""
Vdrive source 0 DC 0
Rsource source input 50
Cinput input 0 1p
Lline input output 1n
Coutput output 0 1p
Rload output 0 50
""")
compiled = compile_gpu(circuit; backend=:metal, precision=Float32)
trace = simulate_gpu(compiled, range(0, 5e-9; length=101);
    waveforms=Dict("vdrive" => SinusoidalSource(0.01, 1e9; phase=-pi/2)),
    maxstep=1e-12, probes=(nodes=["output"], branches=["lline"]))
node_voltage(trace, "output")
```

## Source and development

The source is in [`helpers/CircuitDynamicsGPU`](https://github.com/CircuitDynamics/CircuitDynamics.jl/tree/main/helpers/CircuitDynamicsGPU) of the [CircuitDynamics.jl](https://github.com/CircuitDynamics/CircuitDynamics.jl) repository. Issues and pull requests go to [CircuitDynamics.jl](https://github.com/CircuitDynamics/CircuitDynamics.jl/issues).

## Documentation

The full API is documented in the [CircuitDynamics.jl manual](https://circuitdynamics.github.io/CircuitDynamics.jl/dev/):

- [Companion packages: CircuitDynamicsGPU.jl](https://circuitdynamics.github.io/CircuitDynamics.jl/dev/companions/#CircuitDynamicsGPU.jl)

## License

BSD 3-Clause License, Copyright (c) 2026, CircuitDynamics.jl contributors.
