Historically `isa` was part of the object structure and it was an easy way to get at the class of an object. This doesn't work in **mulle-objc**, because `isa` is outside the structure for regular objects or doesn't even exist for tagged pointers.

For backwards compatibility `isa` is defined as a shortcut for calling as `_mulle_objc_object_get_isa`.

```
#ifndef MULLE_OBJC_NO_ISA_HACK
# define isa       ((Class) _mulle_objc_object_get_isa( self))
#endif
```

This can be a problem when `isa` is used a normal identifier as in:

```
struct my_struct
{
    int   isa;
}
```

or 

```
void   *isa( void *p)
```

The solution is to compile with `-DMULLE_OBJC_NO_ISA_HACK`.

> This belongs to MulleObjC really.