The runtime loads classes, strings and categories. Strings are always added, so they are not considered here.
The addition of a class or category is delayed until all requirements have been met. A category or class may be delayed indefinetely.

## Class requirements

1. It's superclass must be present
2. The [protocol classes](Creating-a-protocol-class-and-inheriting-methods-from-it) of the class must be present (except if it IS the protocol class)

> Avoid circular dependencies: 
>
> ```
> @class Foo;
> @protocol Foo
> @end
>
> @class Bar;
> @protocol Bar
> @end
>
> @interface Bar <Foo>
> @end
> @interface Foo <Bar>
> @end
> ```

## Category requirements

1. It's class must be present
2. The categories on this class enumerated by `+categoryDependencies` must be present
3. The [protocol classes](Creating-a-protocol-class-and-inheriting-methods-from-it) of the category must be present

> `+categoryDependencies` is a new feature in **mulle-objc** 0.4.x

### Specifiying +categoryDependencies

Assume you have a class **Foo**, which categories **a**, **b**. You want the load order to be **Foo**, **Foo(a)**, **Foo(b)**.

Specify:

```
@implementation Foo( b)

+ (SEL *) categoryDependencies
{
    static SEL   dependencies[] =   
    {
       @selector( a),
       0
    };

    return( dependencies);
}

@end
```

> **Foo** and **Foo( a)** are sequenced properly already by the requirements. You just want to make sure that **Foo( b)** appears after **Foo( a)**.