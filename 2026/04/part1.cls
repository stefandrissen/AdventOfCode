&scoped day 04
&scoped part 1

class {&day}.part{&part}:

   constructor part{&part} (
   ):

      var char cFile = 'example.txt'.
      // var char cFile = 'input.txt'.

      var char cBarCode = '?'.
      var int  iInstructions.

      input from value( '2026/{&day}/' + cFile ).

      repeat while cBarCode > '':

         import unformatted cBarCode.

         if cBarCode > '' then
            iInstructions += getMinimumInstructions( cBarCode ).

      end.

      input close.

      message iInstructions.

   end method.

   method private integer getMinimumInstructions (
      i_cBarCode  as character
   ):

      var int  ix = 1, ixP.
      var char cc, cInst, cPartial, cColors.

      cColors = getUniqueColors( i_cBarCode ).
      if cColors = '' then
         return 1.

      // find shortest repeating string from colors roygbv

      do ix = 1 to length( i_cBarCode ):

         cc = substring( i_cBarCode, ix, 1 ).

         if cc = '?' then do:

            do ixP = 1 to length( cColors ):

                if matchColors( cInst + substring( cColors, ixP, 1 ), i_cBarCode ) then
                  return length( cInst ) + 1.

            end.

            cInst += cc.

         end.
         else do:

            cInst += cc.

            if matchColors( cInst, i_cBarCode ) then
               return length( cInst ).

         end.

      end.

      return ?.

   end method.

   method private character getUniqueColors (
      i_cBarCode  as character
   ):

      var char cColors.

      var char cAllColors = 'roygbv', cColor.
      var int ix.

      do ix = 1 to length( cAllColors ):

         cColor = substring( cAllColors, ix, 1 ).
         if index( i_cBarCode, cColor ) > 0 then
            cColors += cColor.

      end.

      return cColors.

   end method.


   method private logical matchColors (
      i_cInst     as character,
      i_cBarCode  as character
   ):

      var int  ixI = 1, ixB.
      var char cc.

      do ixB = 1 to length( i_cBarCode ):

         cc = substring( i_cBarCode, ixB, 1 ).
         if cc = '?' or cc = substring( i_cInst, ixI, 1 ) then do:

            ixI += 1.
            if ixI > length( i_cInst ) then
               ixI = 1.

         end.
         else
            return false.

      end.

      return true.

   end method.

end class.
