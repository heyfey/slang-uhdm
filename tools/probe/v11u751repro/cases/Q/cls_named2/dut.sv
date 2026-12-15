package rt;
  class holder;
    typedef holder it;
  endclass
  holder::it pv;
  class other; endclass
endpackage
package user;
  import rt::pv;
   import rt::holder;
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
