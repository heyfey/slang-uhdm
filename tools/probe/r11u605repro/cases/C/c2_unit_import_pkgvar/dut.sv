package p;
  int c;
endpackage
import p::*;
module adder (
    input clk,
    input [7:0] a,
    output reg [8:0] c
);
    always @ (posedge clk) begin
        c <= a + 1;
    end
endmodule
