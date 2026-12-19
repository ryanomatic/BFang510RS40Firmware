/* Bench prototype only. Single foreground writer, read after capture stops.
 * Caller supplies storage. No fixed addresses, peripheral access, or motor hooks. */
#include <stdint.h>

enum stage { PAS_SAMPLE = 1, ARBITER_CHANGE = 2, GATE_CHANGE = 3 };
struct event {
    uint32_t ms;
    uint16_t stage, a, b, c;
};
struct trace {
    uint16_t count, full;
    struct event samples[128];
};

void trace_event(volatile struct trace *buffer, uint32_t ms, enum stage stage,
                 uint16_t a, uint16_t b, uint16_t c) {
    uint16_t n = buffer->count;
    if (n >= 128) {
        buffer->full = 1;
        return;
    }
    volatile struct event *e = &buffer->samples[n];
    e->ms = ms;
    e->stage = (uint16_t)stage;
    e->a = a;
    e->b = b;
    e->c = c;
    buffer->count = n + 1;
}

/* Offline export format only. One little-endian 8-byte PAS record. */
int pack_pas(const struct event *sample, uint8_t bytes[8]) {
    if (sample->stage != PAS_SAMPLE) return 0;
    uint16_t v[] = {(uint16_t)sample->ms, sample->a, sample->b, sample->c};
    for (unsigned i=0; i<4; i++) {
        bytes[2*i] = (uint8_t)v[i];
        bytes[2*i+1] = (uint8_t)(v[i] >> 8);
    }
    return 1;
}

#ifdef TRACE_TEST
int main(void) {
    struct trace t = {0};
    uint8_t packed[8];
    trace_event(&t,65530,PAS_SAMPLE,750,1234,4096);
    trace_event(&t,65531,ARBITER_CHANGE,1,2,3);
    trace_event(&t,65540,PAS_SAMPLE,800,0,0);
    if (!pack_pas(t.samples,packed) || packed[0]!=250 || packed[1]!=255 ||
        packed[2]!=238 || packed[3]!=2 || packed[4]!=210 || packed[5]!=4 ||
        packed[6]!=0 || packed[7]!=16) return 1;
    if (pack_pas(t.samples+1,packed) || !pack_pas(t.samples+2,packed) ||
        packed[0]!=4 || packed[1]!=0) return 2;
    for (unsigned i=3;i<150;i++) trace_event(&t,i,GATE_CHANGE,0,0,0);
    return !(t.count==128 && t.full && t.samples[0].ms==65530 && t.samples[127].ms==127);
}
#endif
