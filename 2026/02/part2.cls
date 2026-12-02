class 02.part2:

    constructor part2 (
   ):

      // var char cfile = 'example.txt'.
      var char cfile = 'input.txt'.

      var char cWaypoints = 'roygbv', cInstructions, cInstruction, cc,
               cLongest = 'rvbgyo'.
      var int  iLen, ix, iy, iPos = 1, iPosNew, iDistance.


      input from value( '2026/02/' + cfile ).
      import unformatted cInstructions.
      input close.

      iLen = length( cInstructions ).

      do iy = 1 to length( cLongest ):

         cc = substring( cLongest, iy, 1 ).

         do ix = 1 to iLen:

            cInstruction = substring( cInstructions, ix, 1 ).
            if cInstruction = cc then do:

               iPosNew = index( cWaypoints + cWaypoints, cInstruction, iPos + 1 ).

               iDistance += iPosNew - iPos.

               iPos = iPosNew modulo length( cWaypoints ).

            end.

         end.

      end.

      message iDistance.

   end constructor.

end class.
