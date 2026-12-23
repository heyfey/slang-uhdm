package p;
  int m_children[string];
  function automatic void f();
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
  adder dut(.clk(clk), .c(w));
endmodule
