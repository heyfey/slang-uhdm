package up;
  class ph;
    typedef int edges_t[$];
  endclass
  class hop;
    extern function int g();
  endclass
  function int hop::g();
    ph::edges_t e;
    e.push_back(1);
    return e.size();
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
