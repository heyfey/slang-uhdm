package up;
  typedef logic signed [63:0] it_t;
  typedef logic [7:0] bt_t;
  class res #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(it_t, bt_t) tmp;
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
