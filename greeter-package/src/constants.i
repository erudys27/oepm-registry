/* Scale factor used by example.calculator.Calculator.
   Deliberately named as a bare "constants.i" with no example/calculator/
   prefix, and placed at the package's own PROPATH root (src/) rather than
   inside example/calculator/ - this is the setup that causes the include
   collision demonstrated in consumer-app/WALKTHROUGH.md. */
define variable iScaleFactor as integer no-undo initial 100.
