package up;
  class ph;
    typedef bit edges_t[int];
    edges_t m;
    extern function int g(ref edges_t pr);
  endclass
  function int ph::g(ref edges_t pr);
    pr[3] = 1;
    return pr.num();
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
    $display(o.g(o.m), ap::k);
  end
endmodule
