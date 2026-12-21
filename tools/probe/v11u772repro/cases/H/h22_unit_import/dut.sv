package up;
  class ph;
    typedef bit edges_t[int];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr[3] = 1;
    return pr.num();
  endfunction
endpackage
import up::*;
module top;
  ph o;
  initial begin
    o = new;
    $display(o.g());
  end
endmodule
