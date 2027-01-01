`define A
module m (input [3:0] a, output reg [3:0] b, output [3:0] c);
  always @* begin `ifdef A b = a; `else b = ~a; `endif end
    assign c = a;
endmodule
