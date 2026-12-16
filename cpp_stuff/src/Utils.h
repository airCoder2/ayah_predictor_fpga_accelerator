#pragma once

#include <xtime_l.h>

#include <iostream>
#include <string>

namespace ML {

inline void logInfo(const std::string& msg) { std::cout << "[Info]: " << msg << std::endl; }
inline void logWarn(const std::string& msg) { std::cout << "[Warning]: " << msg << std::endl; }
inline void logError(const std::string& msg) { std::cout << "[Error]: " << msg << std::endl; }

class Timer {
   public:
    std::string name;
    float milliseconds = 0;

    explicit Timer(const std::string& name) : name(name) {}

    void start() { XTime_GetTime(&begin); }

    void stop() {
        XTime end;
        XTime_GetTime(&end);
        milliseconds = (end - begin) * 1000.0f / COUNTS_PER_SECOND;
    }

   private:
    XTime begin = 0;
};

}  // namespace ML
