class example.doubleCalculator.DoubleCalculator:

    /* Real cross-package reference to both example.calculatorone and
       example.calculatortwo. This package's own openedge-project.json
       depends on both — and since calculatorone wants example.greeter
       ^1.0.0 while calculatortwo wants example.greeter ^2.0.0, installing
       this package is what triggers the version conflict. See
       ../../consumer-app/WALKTHROUGH.md or the repo root README's
       "Getting started" for how to run oepm install against it. */
    method public character Describe():
        define variable oOne as example.calculatorone.CalculatorOne no-undo.
        define variable oTwo as example.calculatortwo.CalculatorTwo no-undo.

        oOne = new example.calculatorone.CalculatorOne().
        oTwo = new example.calculatortwo.CalculatorTwo().

        return oOne:Describe() + " / " + oTwo:Describe().
    end method.

end class.
