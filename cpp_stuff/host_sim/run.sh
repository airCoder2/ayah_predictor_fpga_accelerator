#!/bin/sh
# PC run of the inference code. Run from cpp_stuff.
g++ -std=c++17 -O3 -march=native -Ihost_sim -Isrc host_sim/sim.cpp host_sim/FileIO.cpp src/Encoder.cpp src/hw/Dma.cpp src/layers/*.cpp -o host_sim/sim && ./host_sim/sim
