package up;
  class ph;
    typedef int list_t[$];
    extern task t(int n);
  endclass
  task ph::t(int n);
    for (int i = 0; i < n; i++) begin
      list_t lq;
      lq.push_back(i);
    end
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    o.t(2);
    $display(ap::k);
  end
endmodule
