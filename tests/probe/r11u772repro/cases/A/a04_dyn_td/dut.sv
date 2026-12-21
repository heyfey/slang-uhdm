package up;
  class ph;
    typedef int edges_t[];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr = new[2];
    return pr.size();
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
