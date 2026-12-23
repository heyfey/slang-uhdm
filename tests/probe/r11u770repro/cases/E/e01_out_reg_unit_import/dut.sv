package p;
  class b;
  endclass
endpackage
import p::*;
module adder (
    input clk,
    input [7:0] a,
    input [7:0] b,
    output reg [8:0] c
);
    always @ (posedge clk) begin
        c <= a + b;
    end
endmodule: adder
module top;
  bit clk;
  reg [7:0] a, b;
  wire [8:0] c;
  adder dut(.clk(clk), .a(a), .b(b), .c(c));
endmodule
