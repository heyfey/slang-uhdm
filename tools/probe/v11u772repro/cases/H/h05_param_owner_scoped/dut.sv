package up;
  class ph #(type T = int);
    typedef T edges_t[int];
  endclass
  class hop;
    extern function int g();
  endclass
  function int hop::g();
    ph#(int)::edges_t e;
    e[3] = 1;
    return e.num();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
