You read [mulle_objc: inheriting methods from protocols](https://www.mulle-kybernetik.com/weblog/2015/mulle_objc_inheriting_from_protocols.html) and you want to try it out. Here's how it works:

`MyProtocol.h:`

```
@class MyProtocol;        // this is necessary
@protocol MyProtocol;     // define a protocol
+ (void) hello;
@end
```

`MyProtocol.m:`

```
#import "MyProtocol.h"
#include <stdio.h>

@interface MyProtocol < MyProtocol>  // define a root class of same name
@end                                 // that implements the protocol

@implementation MyProtocol

+ (void) hello
{
   printf( "Hello\n");
}
@end
```

`test.m`:
```
#import "MyProtocol.h"

@interface MyClass < MyProtocol>
@end

@implementation MyClass
@end

int   main( int argc, char *argv[])
{
   [MyClass hello];  // inherited -hello implementation from protocol
   return( 0);
}
```

> In the future there might be a new keyword `@protocolclass`.
