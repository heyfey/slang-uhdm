package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern static function void f();
  endclass
  function void comp::f();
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
  sub s(clk);
  up::comp c;
  initial c = new;
endmodule
