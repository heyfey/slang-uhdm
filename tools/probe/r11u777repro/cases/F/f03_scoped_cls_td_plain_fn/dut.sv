package up;
  class qq #(type T = int);
    T items[$];
  endclass
  class types;
    typedef qq#(int) rq_t;
  endclass
  class comp;
    int m;
    extern function int f();
  endclass
  function int comp::f();
    types::rq_t rq;
    rq = new;
    return rq.items.size();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new;
    $display(o.f(), ap::k);
  end
endmodule
