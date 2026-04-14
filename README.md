# Exponential Minus Logarithm

A for-fun implementation of the recent paper demonstrating the
[EML operator and one generate the entire standard arithmetic operators](https://arxiv.org/abs/2603.21852)

To compile,

```bash
ghc -dynamic eml.hs 
```

The application expects EML is reverse polish notation. The grammar is very simple,

```
EXPRESSION = 1 | eml EXPRESSION EXPRESSION
```
