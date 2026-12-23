package up;
  class ph;
    typedef bit edges_t[int];
    extern function edges_t g();
  endclass
  function ph::edges_t ph::g();
    edges_t pr;
    pr[3] = 1;
    return pr;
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
    $display(o.g().num(), ap::k);
  end
endmodule
