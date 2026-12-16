#pragma once

#include <cstddef>

namespace ML {

// CPU work to do while waiting for the accelerator or the DMA. step() must be short (tens of us),
// since the next tile can only start after it returns.
class Background {
   public:
    virtual ~Background() {}
    virtual bool step() = 0;                               // does one piece of work, false if there is none
    virtual void columnsReady(std::size_t /*columns*/) {}  // the first `columns` output columns are complete
};

}  // namespace ML
