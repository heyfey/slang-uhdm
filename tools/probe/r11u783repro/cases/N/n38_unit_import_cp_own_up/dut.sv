package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(it_t) tmp;
  endfunction
endpackage
package cp;
  import up::*;
  int k;
endpackage
package dp;
  int m;
endpackage
import cp::*;
module top;
  import dp::*;
  up::comp c;
  initial begin
    c = new;
    $display(k, m);
  end
endmodule
