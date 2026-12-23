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
module sub(input logic clk);
  import cp::*;
  logic d;
  always @(posedge clk) d <= ~d;
endmodule
module top;
  logic clk;
  for (genvar i = 0; i < 3; i++) begin : g
    sub s(clk);
  end
  up::comp c;
  initial c = new;
endmodule
