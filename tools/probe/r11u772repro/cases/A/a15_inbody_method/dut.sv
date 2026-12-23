package up;
  class ph;
    typedef bit edges_t[int];
    function int g();
      edges_t pr;
      pr[3] = 1;
      return pr.num();
    endfunction
  endclass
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
