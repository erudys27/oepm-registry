class example.greeter.Greeter:

    method public character Greet(input pName as character):
        return "Hello, " + pName + "!".
    end method.

    method public character GreetFormally(input pTitle as character, input pName as character):
        return "Good day, " + pTitle + " " + pName + ".".
    end method.

    method public character Farewell(input pName as character):
        return "Goodbye, " + pName + ".".
    end method.

end class.
