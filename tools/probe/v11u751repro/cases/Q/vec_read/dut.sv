package rt;
  class holder;
    typedef logic [3:0] it;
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
endpackage
module top ();
  import user::*;
  c o;
endmodule
