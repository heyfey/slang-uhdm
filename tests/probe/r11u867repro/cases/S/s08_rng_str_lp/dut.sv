module top(input [4:0] i, output o);
  localparam [39:0] p = "FALSE";
  assign o = p[i];
endmodule
