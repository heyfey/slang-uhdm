package up;
  class ph;
    typedef bit edges_t[ph];
  endclass
  class hop;
    extern task t(output int n);
  endclass
  task hop::t(output int n);
    ph::edges_t e;
    e[null] = 1;
    n = e.num();
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import up::*;
  int j;
endpackage
module top;
  up::hop o;
  int n;
  initial begin
    o = new;
    o.t(n);
    $display(n, ap::k, bp::j);
  end
endmodule
