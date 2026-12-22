package up;
  typedef logic signed [63:0] it_t;
  typedef bit [7:0] bt_t;
  typedef int ot_t;
  int uv;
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
package zz;
  int zv;
endpackage
module sub(input logic clk);
  import cp::*;
  logic d;
  always @(posedge clk) d <= ~d;
  function void f();
    import up::ot_t;
  endfunction
endmodule
module top;
  logic clk;
  sub s(clk);
  up::comp c;
  initial c = new;
endmodule
