package up;
  class ph;
    typedef bit edges_t[int];
    extern function int g();
  endclass
  function int ph::g();
    ph::edges_t e;
    e[3] = 1;
    return e.num();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
