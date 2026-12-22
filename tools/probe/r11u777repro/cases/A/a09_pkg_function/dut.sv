package up;
  class ph;
    int m;
  endclass
  typedef bit edges_t[ph];
  function automatic int walk(edges_t e);
    edges_t visited;
    int n = 0;
    foreach (e[succ]) begin
      if (!visited.exists(succ)) n++;
    end
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::edges_t e;
  initial $display(up::walk(e), ap::k);
endmodule
