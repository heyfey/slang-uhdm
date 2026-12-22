package tp;
  typedef logic signed [63:0] it_t;
  typedef int ot_t;
  class tc;
  endclass
endpackage
package up;
  import tp::*;
  typedef bit [7:0] xt_t;
  typedef int uo_t;
  class res #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(it_t, it_t) tmp;
    res#(xt_t, xt_t) tmp2;
  endfunction
endpackage
package cp;
  import up::*;
  int k;
endpackage
module sub(input logic clk);
  import cp::*;
  import tp::ot_t;
  logic d;
  always @(posedge clk) d <= ~d;
endmodule
module top;
  logic clk;
  sub s(clk);
  up::comp c;
  initial c = new;
endmodule
