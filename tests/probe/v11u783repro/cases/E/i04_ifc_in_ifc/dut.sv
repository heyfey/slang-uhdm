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
interface outer(input logic clk);
  bf bi(clk);
endinterface
module top;
  logic clk;
  outer o(clk);
  up::comp c;
  initial c = new;
endmodule
