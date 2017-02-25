If you are messaging a `Protocol` you are out of luck.

Otherwise rewrite

```
+ (BOOL) conformsToProtocol:(Protocol *) protocol
```

as

```
+ (BOOL) conformsToProtocol:(PROTOCOL) protocol
```

If you need to stay backwards compatible, consider

```
#ifndef __MULLE_OBJC___
typedef Protocol   *PROTOCOL
#endif
```

or

```
#ifndef __MULLE_OBJC___
#define PROTOCOL   (Protocol *)
#endif


