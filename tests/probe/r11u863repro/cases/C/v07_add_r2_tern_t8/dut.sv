module top;
  localparam C = 1;
  localparam A = 2;
  localparam T = A + 1;
  wire [7:0] o1;
  assign o1 = (C == 1) ? T : 2;
endmodule
