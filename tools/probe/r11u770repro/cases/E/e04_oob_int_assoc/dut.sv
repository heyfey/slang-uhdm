package p;
  class comp;
    protected int m_children[string];
    extern function void f();
  endclass
  function void comp::f();
    foreach (m_children[c]) begin
      int tmp = m_children[c];
    end
  endfunction
endpackage
import p::*;
module adder (
    input clk,
    output reg [8:0] c
);
    always @ (posedge clk) c <= 1;
endmodule: adder
module top;
  bit clk;
  wire [8:0] w;
  comp x;
  adder dut(.clk(clk), .c(w));
  initial x = new;
endmodule
