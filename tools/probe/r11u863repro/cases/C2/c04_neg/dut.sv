module top;
  localparam C = 1;
  localparam T = -3;
  wire [7:0] o;
  assign o = (C == 1) ? T : 2;
endmodule
