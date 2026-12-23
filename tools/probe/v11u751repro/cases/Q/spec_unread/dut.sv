package rt;
  class pq #(type T=int); endclass
  class holder;
    typedef pq#(int) it;
  endclass
  holder::it pv;
  class other; endclass
endpackage
package user;
  import rt::*;
    class c;
    function int f();
      return 0;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
endmodule
