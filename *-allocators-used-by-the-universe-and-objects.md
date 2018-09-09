All memory location is done using [mulle-allocator](https://github.com/mulle-c/mulle-allocator). There are
various allocators use:

Allocator   | Accessor                                        | Description 
------------|-------------------------------------------------|--------------------------
Universe    | `_mulle_objc_universe_get_allocator`            | Used to construct classes, methodlists etc.
Foundation  | `_mulle_objc_universe_get_foundation_allocator` | The default allocator to be placed into infraclasses
Infraclass  | `_mulle_objc_infraclass_get_allocator`          | The allocator to use for instance memory

