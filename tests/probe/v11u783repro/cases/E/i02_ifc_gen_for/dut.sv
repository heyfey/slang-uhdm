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
interface bf(input logic clk);
  import cp::*;
  logic e;
endinterface
module top;
  logic clk;
  for (genvar i = 0; i < 3; i++) begin : g
    bf b(clk);
  end
  up::comp c;
  initial c = new;
endmodule
