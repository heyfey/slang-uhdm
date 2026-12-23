package up;
  class ph;
    extern function int g();
  endclass
  function int ph::g();
    typedef int q_t[$];
    q_t lq;
    lq.push_back(2);
    return lq[0];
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
