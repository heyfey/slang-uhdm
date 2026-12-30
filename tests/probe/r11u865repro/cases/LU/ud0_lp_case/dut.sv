module top(input [1:0] s, output reg [7:0] o);
  parameter N = 2;
  localparam [N-1:0] A = 'd0, B = 'd1;
  always @* case (s) A: o = 1; B: o = 2; default: o = 0; endcase
endmodule
