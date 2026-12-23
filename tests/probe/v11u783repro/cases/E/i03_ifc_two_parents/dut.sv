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
module m1(input logic clk);
  bf b1(clk);
endmodule
module m2(input logic clk);
  bf b2(clk);
endmodule
module top;
  logic clk;
  m2 x2(clk);
  m1 x1(clk);
  up::comp c;
  initial c = new;
endmodule
