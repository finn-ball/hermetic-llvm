#include <stdint.h>

extern void _Unwind_Resume(void *);
extern void *_Unwind_GetLanguageSpecificData(void *);
extern uintptr_t _Unwind_GetIP(void *);
extern uintptr_t _Unwind_GetRegionStart(void *);
extern void _Unwind_SetGR(void *, int, uintptr_t);
extern void _Unwind_SetIP(void *, uintptr_t);

static volatile void *refs[6];

int main(void) {
    refs[0] = (void *)_Unwind_Resume;
    refs[1] = (void *)_Unwind_GetLanguageSpecificData;
    refs[2] = (void *)_Unwind_GetIP;
    refs[3] = (void *)_Unwind_GetRegionStart;
    refs[4] = (void *)_Unwind_SetGR;
    refs[5] = (void *)_Unwind_SetIP;
    return refs[0] == 0;
}
