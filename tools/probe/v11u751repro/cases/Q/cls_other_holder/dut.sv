package rt;
  class k; endclass
  class holder;
    typedef k it;
  endclass
  holder::it pv;
endpackage
package user;
  import rt::*;
  class c;
    function int f();
      return pv == null;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
endmodule
