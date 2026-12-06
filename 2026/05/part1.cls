&scoped day 05
&scoped part 1

block-level on error undo, throw.

class {&day}.part{&part}:

   define temp-table ttButtons no-undo
      field id as character

      field op    as character
      field op1   as integer
      field op2   as integer

      index ttIx is unique id
      .

   constructor part{&part} (
   ):

      // var char cFile = 'example.txt'.
      var char cFile = 'input.txt'.

      getInput( cFile ).

      message getResults().

   end method.

   define temp-table ttResults no-undo
      field id as int64

      index ttix is unique id
      .

   method private int64 getResults (
   ):

      var int64 iResults.

      define buffer bu1 for ttButtons.
      define buffer bu2 for ttButtons.
      define buffer bu3 for ttButtons.

      define buffer buResult for ttResults.

      var int64 iResult.

      for each bu1, each bu2, each bu3:

         assign
            iResult = pressButton( 0      , buffer bu1 )
            iResult = pressButton( iResult, buffer bu2 )
            iResult = pressButton( iResult, buffer bu3 )
            .

         if not can-find( buResult where buResult.id = iResult ) then do for buResult:

            create buResult.
            buResult.id = iResult.

         end.

      end.

      iResult = 0.
      for each buResult:
         iResult += buResult.id.
      end.

      return iResult.

   end method.

   method private int64 pressButton (
      i_iResult   as int64,
      buffer buButton for ttButtons
   ):

      var int64 iResult = i_iResult.

      case buButton.op:

         when 'digit' then
            assign
               iResult *= 10
               iResult += buButton.op1
               .

         when '*' then
            iResult *= buButton.op1.

         when '/' then
            iResult = truncate( iResult / buButton.op1, 0 ).

         when '->' then
            iResult = int64( replace( string( iResult ), string( buButton.op1 ), string( buButton.op2 ) ) ).

         when 'oct' then
            iResult = octal( iResult ).

         when 'bksp' then
            iResult = truncate( iResult / 10, 0 ).

         otherwise
            undo, throw new Progress.Lang.AppError( buButton.id + ' ' + buButton.op + ': invalid operator', 400 ).

      end case.

      return iResult.

   end method.

   method private int64 octal ( // 123 -> 173 -> 255
      i_iResult as int64
   ):

      var int64 iResult.

      var char cResult.
      var int  iOctal = 8.

      do while i_iResult > 0:

         assign
            cResult     =  string( i_iResult modulo iOctal ) + cResult
            i_iResult   =  truncate( i_iResult / iOctal, 0 )
            .

      end.

      return int64( cResult ).

   end method.

   method private void getInput (
      i_cFile  as character
   ):

      define buffer buButton for ttButtons.

      var char cButtons, cc.
      var int  ix.

      input from value( '2026/{&day}/' + i_cFile ).

      import unformatted cButtons.

      do ix = 1 to num-entries( cButtons, ' ' ):

         cc = right-trim( left-trim( entry( ix, cButtons, ' ' ), '[' ), ']' ).

         create buButton.
         buButton.id = cc.

         if cc begins '*' or cc begins '/' then
            assign
               buButton.op    =  substring( cc, 1, 1 )
               buButton.op1   =  integer( substring( cc, 2, 1 ) )
               .
         else if cc matches '*->*' then
            assign
               buButton.op    =  substring( cc, 2, 2 )
               buButton.op1   =  integer( substring( cc, 1, 1 ) )
               buButton.op2   =  integer( substring( cc, 4, 1 ) )
               .
         else if length( cc ) = 1 and index( '0123456789', cc ) > 0 then
            assign
               buButton.op    =  'digit'
               buButton.op1   =  integer( cc )
               .
         else
            buButton.op = cc.

      end.

      input close.

   end method.

end class.
