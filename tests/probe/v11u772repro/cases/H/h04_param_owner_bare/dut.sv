package up;
  class ph #(type T = int);
    typedef T edges_t[int];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr[3] = 1;
    return pr.num();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph#(int) o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
