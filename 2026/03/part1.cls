&scoped day 03
&scoped part 1

class {&day}.part{&part}:

   define temp-table ttCoOrds no-undo
      field iX as integer
      field iY as integer

      index tt01ix is unique iX iY
      index tt02ix iY iX
      .

   constructor part{&part} (
   ):

      // var char cfile = 'example.txt'.
      var char cFile = 'input.txt'.

      readMap( '2026/{&day}/' + cFile ).

      message countSquares().

   end constructor.

   method private integer countSquares (
   ):

      var int  iSquares.

      define buffer buTL for ttCoOrds.
      define buffer buTR for ttCoOrds.
      define buffer buBL for ttCoOrds.
      define buffer buBR for ttCoOrds.

      var int iSize.

      for each buTL:

         for each buTR
            where buTR.iY = buTL.iY
            and   buTR.iX > buTL.iX
         :

            iSize = buTR.iX - buTL.iX.

            if can-find(
                  buBL
                     where buBL.iY  =  buTL.iY + iSize
                     and   buBL.iX  =  buTL.iX
               )
               and can-find(
                  buBR
                     where buBR.iY  =  buTR.iY + iSize
                     and   buBR.iX  =  buTR.iX
               )
            then
               iSquares += 1.

         end.

      end.

      return iSquares.

   end method.

   method private void readMap (
      i_cFile  as character
   ):

      define buffer bu for ttCoOrds.

      var char cLine = '?'.
      var int  iLen, iX, iY.

      input from value( i_cFile ).

      repeat while cLine > '':

         import unformatted cLine.
         iLen = length( cLine ).
         do iY = 1 to iLen:

            if substring( cLine, iY, 1 ) = '#' then do for bu:

               create bu.
               assign
                  bu.iX  =  iX
                  bu.iY  =  iY - 1
                  .

            end.

         end.

         iX += 1.

      end.

      input close.

   end method.

end class.
