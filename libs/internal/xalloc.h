#ifndef CLIBS_XALLOC_H
#define CLIBS_XALLOC_H

#include <stdio.h>
#include <stdlib.h>

static inline void *xmalloc(size_t size)
{
    void *ptr = malloc(size);

    if (ptr == NULL && size != 0)
    {
        fprintf(stderr, "fatal: out of memory\n");
        abort();
    }

    return ptr;
}

static inline void *xrealloc(void *ptr, size_t size)
{
    void *new_ptr = realloc(ptr, size);

    if (new_ptr == NULL && size != 0)
    {
        fprintf(stderr, "fatal: out of memory\n");
        abort();
    }

    return new_ptr;
}

#endif /* CLIBS_XALLOC_H */
