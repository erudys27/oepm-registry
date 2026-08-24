class example.calculator.Calculator:

    {constants.i}

    method public integer Add(input pLeft as integer, input pRight as integer):
        return pLeft + pRight.
    end method.

    method public integer Subtract(input pLeft as integer, input pRight as integer):
        return pLeft - pRight.
    end method.

    method public integer Multiply(input pLeft as integer, input pRight as integer):
        return pLeft * pRight.
    end method.

    method public decimal Divide(input pLeft as integer, input pRight as integer):
        if pRight = 0 then
            return ?.
        return pLeft / pRight.
    end method.

    method public integer ScaleByFactor(input pValue as integer):
        return pValue * iScaleFactor.
    end method.

    method public integer Max(input pLeft as integer, input pRight as integer):
        if pLeft > pRight then
            return pLeft.
        return pRight.
    end method.

    method public integer Min(input pLeft as integer, input pRight as integer):
        if pLeft < pRight then
            return pLeft.
        return pRight.
    end method.

    method public logical IsEven(input pValue as integer):
        return pValue modulo 2 = 0.
    end method.

    method public integer Power(input pBase as integer, input pExponent as integer):
        define variable iResult as integer no-undo initial 1.
        define variable iCounter as integer no-undo.

        do iCounter = 1 to pExponent:
            iResult = iResult * pBase.
        end.

        return iResult.
    end method.

    method public integer Clamp(input pValue as integer, input pMin as integer, input pMax as integer):
        if pValue < pMin then
            return pMin.
        if pValue > pMax then
            return pMax.
        return pValue.
    end method.

    /* Real cross-package reference: this package depends on
       example.greeter (declared in this package's own openedge-project.json),
       not just something consumer-app happens to also depend on directly.
       If a consumer only installs example.calculator and oepm doesn't
       resolve this transitively, example.greeter.Greeter won't be on
       PROPATH and this method won't compile. */
    method public character Describe():
        define variable oGreeter as example.greeter.Greeter no-undo.

        oGreeter = new example.greeter.Greeter().
        return oGreeter:Greet("Calculator").
    end method.

end class.
