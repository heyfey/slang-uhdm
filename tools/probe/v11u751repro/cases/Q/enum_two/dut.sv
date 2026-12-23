package rt;
  class holder;
    typedef enum {A, B} it;
  endclass
  holder::it pv;
  class other; endclass
endpackage
package user;
  import rt::*;
    class c;
    function int f();
      return int'(pv);
    endfunction
  endclass
  class d;
    function int g();
      return 0;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
endmodule
