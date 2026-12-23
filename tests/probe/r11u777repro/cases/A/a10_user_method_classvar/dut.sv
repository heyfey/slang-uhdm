package up;
  class ph;
    int m;
    extern function int walk(int a);
    function int f(int x);
      return x + m;
    endfunction
  endclass
  function int ph::walk(int a);
    ph t;
    int n = 0;
    t = this;
    n = t.f(a);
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
