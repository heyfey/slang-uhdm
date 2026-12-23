package p;
  class comp;
    protected comp m_children[string];
    extern function void f();
  endclass
  function void comp::f();
    foreach (m_children[c]) begin
      comp tmp = m_children[c];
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
  wire [8:0] c;
  comp x;
  adder dut(.clk(clk), .c(c));
  initial x = new;
endmodule
