package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class box #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(box#(it_t)) tmp;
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
