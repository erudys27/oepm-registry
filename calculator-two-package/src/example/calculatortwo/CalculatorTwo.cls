class example.calculatortwo.CalculatorTwo:

    method public integer Multiply(input pLeft as integer, input pRight as integer):
        return pLeft * pRight.
    end method.

    /* Real cross-package reference, same pattern as
       example.calculator.Calculator.Describe() — wants example.greeter
       ^2.0.0, which the registry's actual example.greeter (1.0.0) does not
       satisfy. See ../../version-conflict-app/README.md. */
    method public character Describe():
        define variable oGreeter as example.greeter.Greeter no-undo.

        oGreeter = new example.greeter.Greeter().
        return oGreeter:Greet("CalculatorTwo").
    end method.

end class.
