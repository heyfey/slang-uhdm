package rt;
  class holder #(type T=int);
  endclass
  holder#(int)::T pv;
endpackage
package user;
  import rt::*;
  class c;
    function int f();
      return pv;
    endfunction
  endclass
endpackage
module top ();
  import user::*;
  c o;
endmodule
