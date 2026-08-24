class example.printer.Printer:

    method public character Print(input pName as character):
        define variable oGreeter as example.greeter.Greeter no-undo.

        oGreeter = new example.greeter.Greeter().
        return oGreeter:Greet(pName).
    end method.

end class.
