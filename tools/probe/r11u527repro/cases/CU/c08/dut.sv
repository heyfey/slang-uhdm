module m(input logic rst, logic [7:0] a, b [3:0], output logic c);
  assign c = b[1][0] ^ a[0];
endmodule
