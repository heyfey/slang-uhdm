package up;
  class ph;
    typedef int q_t[$];
    extern function int walk(int a);
  endclass
  function int ph::walk(int a);
    q_t q;
    int n = 0;
    q.push_back(a);
    q.insert(0, a);
    n = q.size();
    return n;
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
    $display(o.walk(1), ap::k);
  end
endmodule
