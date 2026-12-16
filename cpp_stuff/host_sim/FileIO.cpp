// PC version of io/FileIO.cpp: /data/... on the SD card is data/... here
#include <fstream>
#include <stdexcept>

#include "io/FileIO.h"

namespace ML {
void mountSdCard() {}
void readFile(const std::string& path, void* dest, std::size_t bytes) {
    std::ifstream f(path.substr(1), std::ios::binary | std::ios::ate);
    if (!f || static_cast<std::size_t>(f.tellg()) != bytes) throw std::runtime_error("cannot read " + path);
    f.seekg(0);
    f.read(static_cast<char*>(dest), bytes);
}
}  // namespace ML
