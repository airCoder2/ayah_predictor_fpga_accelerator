#pragma once

// SD card access (FatFs). Paths are the ones on the card, e.g. /data/...

#include <cstddef>
#include <string>
#include <vector>

namespace ML {

// Mounts the SD card. Throws if it fails.
void mountSdCard();

// Reads exactly `bytes` bytes of a file into dest. Throws if the file is missing or has another size.
void readFile(const std::string& path, void* dest, std::size_t bytes);

// Reads a whole binary file holding `count` elements of type T
template <typename T>
std::vector<T> loadBinary(const std::string& path, std::size_t count) {
    std::vector<T> data(count);
    readFile(path, data.data(), count * sizeof(T));
    return data;
}

}  // namespace ML
