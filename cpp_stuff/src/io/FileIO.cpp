#include "FileIO.h"

#include <ff.h>

#include <cstring>
#include <stdexcept>

#include "../Utils.h"

namespace ML {

void mountSdCard() {
    static FATFS fatfs;
    if (f_mount(&fatfs, "/", 1) != FR_OK)
        throw std::runtime_error("Failed to mount SD card. Is it plugged in?");
}

void readFile(const std::string& path, void* dest, std::size_t bytes) {
    FIL file;
    FRESULT result = f_open(&file, path.c_str(), FA_OPEN_EXISTING | FA_READ);
    if (result != FR_OK)
        throw std::runtime_error("Failed to open " + path + " (FRESULT " + std::to_string((int)result) + ")");

    const bool sizeOk = f_size(&file) == bytes;
    UINT bytesRead = 0;
    // the SD driver does DMA into the buffer, so read through a cache line aligned one
    alignas(32) static char chunk[32768];
    while (sizeOk && result == FR_OK && bytesRead < bytes) {
        const UINT want = bytes - bytesRead < sizeof(chunk) ? bytes - bytesRead : sizeof(chunk);
        UINT got = 0;
        result = f_read(&file, chunk, want, &got);
        std::memcpy(static_cast<char*>(dest) + bytesRead, chunk, got);
        bytesRead += got;
        if (got != want) break;
    }
    f_close(&file);

    if (!sizeOk || result != FR_OK || bytesRead != bytes)
        throw std::runtime_error("Wrong size or read error: " + path + " (expected " + std::to_string(bytes) + " bytes)");
    logInfo("Loaded " + path);
}

}  // namespace ML
