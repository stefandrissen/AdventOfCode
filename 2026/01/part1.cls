class 01.part1:

   constructor part1 (
   ):

      // this-object( 'example.txt' ).
      this-object( 'input.txt' ).

   end constructor.


   define temp-table ttIds no-undo
      field id    as int
      field count as int

      index tt01ix is unique id
      index tt02ix count
      .

   constructor part1 (
      i_cfile as character
   ):

      define buffer buId for ttIds.

      var int id, iTop = 3.

      input from value( '2026/01/' + i_cfile ).

      repeat:

         import id.

         do for buId:

            find buId where buId.id = id no-error.
            if not available buId then do:
               create buId.
               buId.id = id.
            end.

            buId.count += 1.

         end.

      end.

      input close.

      id = 1.

      for each buId by buId.count descending while iTop > 0:

         assign
            id *= buId.id
            iTop -= 1
            .

      end.

      message id view-as alert-box.

   end constructor.

end class.
