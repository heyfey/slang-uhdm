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
  assign d = clk;
endmodule
module top;
  logic clk;
  sub s1(clk);
  sub s2(clk);
  up::comp c;
  initial c = new;
endmodule
