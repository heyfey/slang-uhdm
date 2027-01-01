module m (input [3:0] i, output [3:0] o);
  wire [3:0] w [2];
  assign w[0] = i;
  assign o = w[0];
endmodule
