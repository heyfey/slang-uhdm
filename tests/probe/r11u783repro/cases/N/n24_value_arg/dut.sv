package up;
  parameter int W = 8;
  class res #(int N=1);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(W) tmp;
  endfunction
endpackage
package cp;
  import up::*;
  int k;
endpackage
module top;
  import cp::*;
  up::comp c;
  initial begin
    c = new;
    $display(k);
  end
endmodule
