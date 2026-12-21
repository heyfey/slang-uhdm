package up;
  class ph;
    typedef string edges_t[string];
    extern task t(output int n);
  endclass
  task ph::t(output int n);
    edges_t pr;
    pr["a"] = "b";
    n = pr.num();
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  int n;
  initial begin
    o = new;
    o.t(n);
    $display(n, ap::k);
  end
endmodule
