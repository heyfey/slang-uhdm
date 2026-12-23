package up;
  class qq #(type T = int);
    T items[$];
  endclass
  class types;
    typedef qq#(int) rq_t;
  endclass
  class comp;
    int m;
    extern function new(string name);
  endclass
  function comp::new(string name);
    types::rq_t rq;
    rq = new;
    m = rq.items.size();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new("x");
    $display(o.m, ap::k);
  end
endmodule
