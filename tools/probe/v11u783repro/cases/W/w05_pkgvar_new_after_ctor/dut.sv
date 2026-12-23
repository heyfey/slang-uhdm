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
  res#(it_t) pv = new;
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
  sub s(clk);
  up::comp c;
  initial c = new;
endmodule
