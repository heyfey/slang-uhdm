module m #(parameter P = 3'b111) (input [P:0] i);
  wire [P:0] w;
  reg [3:0] r [0:P];
endmodule
module top;
  m u();
  defparam u.P = 5;
endmodule
