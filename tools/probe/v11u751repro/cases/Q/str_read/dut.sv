package rt;
  class holder;
    typedef string it;
  endclass
  holder::it pv;
  class other; endclass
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
