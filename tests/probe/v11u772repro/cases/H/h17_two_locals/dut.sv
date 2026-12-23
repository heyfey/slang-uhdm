package up;
  class ph;
    typedef bit edges_t[int];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pa;
    edges_t pb, pc;
    pa[3] = 1;
    pb[4] = 1;
    pc[5] = 1;
    return pa.num() + pb.num() + pc.num();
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
