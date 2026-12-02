class 02.part1:

   constructor part1 (
   ):

      var char cfile = 'example.txt'.
      // var char cfile = 'input.txt'.

      var char cWaypoints = 'roygbv', cInstructions, cInstruction.
      var int  iLen, ix, iPos = 1, iPosNew, iDistance.

      input from value( '2026/02/' + cfile ).
      import unformatted cInstructions.
      input close.

      iLen = length( cInstructions ).

      do ix = 1 to iLen:

         cInstruction = substring( cInstructions, ix, 1 ).
         iPosNew = index( cWaypoints + cWaypoints, cInstruction, iPos + 1 ).

         iDistance += iPosNew - iPos.

         iPos = iPosNew modulo length( cWaypoints ).

      end.

      message iDistance.

   end constructor.

end class.
