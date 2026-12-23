module m(input logic [7:0] a, b [3:0], output logic [31:0] y);
  localparam int W = $bits(b);
  assign y = W;
endmodule
