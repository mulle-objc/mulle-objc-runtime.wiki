If your root class conforms to the **NSObject** protocol. You may receive some warning about implementations missing, because the compiler is not smart enough to figure out, if there is a protocol class providing the necessary implementation.

Add this to your header:

```
@interface MyRootClass (NSObjectProtocolProvided)

+ (id) new;
+ (id) instantiate;

- (id) init;
- (NSUInteger) hash;
- (id) immutableInstance;
- (id) _becomeRootObject;
- (id) _pushToParentAutoreleasePool;

@end
```
