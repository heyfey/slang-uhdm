module top(input a, input [15:0] v, output y);
  parameter S = "\x41BC";
  localparam [40:1] SR = S;
  wire [63:0] w = SR;
  assign y = w[0] & a;
endmodule
