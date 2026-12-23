package up;
  class ph;
    typedef bit [3:0] edges_t;
  endclass
  class hop;
    extern function int g();
  endclass
  function int hop::g();
    ph::edges_t e;
    e = 1;
    return e;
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
