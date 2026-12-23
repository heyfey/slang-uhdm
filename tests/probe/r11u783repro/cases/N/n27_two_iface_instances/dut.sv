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
interface bfm(input logic clk);
  import cp::*;
  logic d;
  always @(posedge clk) d <= ~d;
endinterface
module top;
  logic clk;
  bfm b1(clk);
  bfm b2(clk);
  up::comp c;
  initial c = new;
endmodule
