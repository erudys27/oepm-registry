class example.calculatorone.CalculatorOne:

    method public integer Add(input pLeft as integer, input pRight as integer):
        return pLeft + pRight.
    end method.

    /* Real cross-package reference, same pattern as
       example.calculator.Calculator.Describe() — wants example.greeter
       ^1.0.0. See ../../version-conflict-app/README.md. */
    method public character Describe():
        define variable oGreeter as example.greeter.Greeter no-undo.

        oGreeter = new example.greeter.Greeter().
        return oGreeter:Greet("CalculatorOne").
    end method.

end class.
