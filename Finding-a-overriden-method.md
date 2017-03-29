> This is a new feature in **mulle-objc** 0.4.x

This is an example class:

`Foo.h`:

```
@interface Foo
+ (void) hello;
@end
```


`Foo.m`:

```
#include <mulle_objc/mulle_objc.h>
#include <stdio.h>

@implementation Foo
+ (void) hello
{
   printf( "Helo");
}
@end
```

And a category on **Foo** fixes the misspelling:

`Foo+TypoFix.m`:

```
#include <mulle_objc/mulle_objc.h>
#include <stdio.h>

@implementation Foo( TypoFix)
+ (void) hello
{
   printf( "Hello");
}
@end
```

But then we need another category to fix the missing linefeed. 

`Foo+LFFix.m`:

```
#include <mulle_objc/mulle_objc.h>
#include <stdio.h>

@implementation Foo( LFFix)

+ (SEL *) categoryDependencies
{
    static SEL   dependencies[] = {  @selector( TypoFix), 0 };
    return( dependencies);
}

+ (void) hello
{
   struct _mulle_objc_class    *cls;
   struct _mulle_objc_method   *this_method;
   struct _mulle_objc_method   *previous_method;

   cls = _mulle_objc_object_get_isa( self);    // isa not +class
   //
   // first we look for the method, that represents the currently executing method
   // ask the runtime to find @selector( Hello) in the category TypoFix
   //
   // It will first search through all the categories, then the class, then the
   // protocol classes and finally the superclass. Since categories are unique
   // this guarantees that our category is found.
   //
   this_method = _mulle_objc_class_search_method( cls, 
                                                  _cmd, // this is @selector( hello)
                                                  NULL, 
                                                  (void *) @selector( TypoFix),
                                                  _mulle_objc_class_get_inheritance( cls));
   assert( method);
   //
   // now that we have a method, we can ask for the previous method for this selector
   // this does the whole search again, but skips our method (yes this could be faster) 
   // 
   previous_method = _mulle_objc_class_search_method( cls, 
                                                      _cmd, 
                                                      _mulle_objc_method_get_implementation( this_method), 
                                                      MULLE_OBJC_ANY_OWNER,
                                                     _mulle_objc_class_get_inheritance( cls));
   if( previous_method)
      (*_mulle_objc_method_get_implementation( previous_method))( cls, _cmd, NULL);
   printf( "\n");
}
@end
```

> Read [Understanding load order of classes and categories](Understanding--load-order-of-classes-and-categories) to learn about `+categoryDependencies`.

## Call Chaining 

If you want to chain all previous methods together you could execute:

```
    while( previous_method = _mulle_objc_class_search_method( cls, 
                                                               _cmd, 
                                                               _mulle_objc_method_get_implementation( this_method), 
                                                               MULLE_OBJC_ANY_OWNER,
                                                              _mulle_objc_class_get_inheritance( cls));
      (*_mulle_objc_method_get_implementation( previous_method))( cls, _cmd, NULL);
```

