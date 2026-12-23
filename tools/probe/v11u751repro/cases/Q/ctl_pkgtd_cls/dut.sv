package rt;
  class holder;
  endclass
  typedef holder it;
  it pv;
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
