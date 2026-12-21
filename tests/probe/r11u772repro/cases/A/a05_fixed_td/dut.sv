package up;
  class ph;
    typedef int edges_t[4];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr[1] = 1;
    return pr[1];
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
