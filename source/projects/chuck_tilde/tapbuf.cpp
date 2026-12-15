#include "tapbuf.h"

#include "chuck_globals.h"
#include "chuck_ugen.h"

void tapbuf_enable(Chuck_Globals_Manager* gm, const char* name)
{
    if (!gm->is_global_ugen_valid(name)) {
        return;
    }
    Chuck_UGen* u = gm->get_global_ugen(name);
    if (u == NULL || u->m_is_buffered) {
        return;
    }
    u->set_is_buffered(TRUE);
    // the parent's flag does not reach its channels
    for (t_CKUINT i = 0; i < u->m_multi_chan_size; i++) {
        u->m_multi_chan[i]->set_is_buffered(TRUE);
    }
}
