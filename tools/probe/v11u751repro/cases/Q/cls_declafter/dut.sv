package rt;
  class other; endclass
  class holder;
    typedef holder it;
  endclass
  holder::it pv;
endpackage
package user;
  import rt::*;
    class c;
    function int f();
      return pv == pv;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
endmodule
