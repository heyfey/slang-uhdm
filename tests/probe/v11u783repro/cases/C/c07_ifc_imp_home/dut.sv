package up;
  typedef logic signed [63:0] it_t;
  typedef int ot_t;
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
  import up::ot_t;
  logic e;
endinterface
module sub(input logic clk);
  import cp::*;
  logic d;
  always @(posedge clk) d <= ~d;
endmodule
module top;
  logic clk;
  sub s(clk);
  bf b(clk);
  up::comp c;
  initial c = new;
endmodule
