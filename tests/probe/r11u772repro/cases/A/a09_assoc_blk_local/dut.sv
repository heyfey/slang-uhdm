package up;
  class ph;
    typedef bit edges_t[ph];
    extern function int g();
  endclass
  function int ph::g();
    int n;
    n = 0;
    begin
      edges_t pr;
      pr[this] = 1;
      n = pr.num();
    end
    return n;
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
