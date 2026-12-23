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
package ap;
  import up::ph;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
