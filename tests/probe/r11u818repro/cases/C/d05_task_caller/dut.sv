package p;
  function int f(int a); $display(a); return a; endfunction
endpackage
package q;
  import p::*;
  class C;
    int v;
    int r;
    extern task t();
    function int f(int a); return a + 1; endfunction
  endclass
  task C::t(); r = f(v); endtask
endpackage
module top;
  import q::*;
  C c;
  initial begin c = new; c.t(); end
endmodule
