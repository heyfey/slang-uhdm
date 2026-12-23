package up;
  class ph;
    int m;
    extern function int sum();
  endclass
  function int ph::sum();
    int a[4];
    int t = 0;
    foreach (a[i]) begin
      t += i;
    end
    return t;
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
    $display(o.sum(), ap::k);
  end
endmodule
