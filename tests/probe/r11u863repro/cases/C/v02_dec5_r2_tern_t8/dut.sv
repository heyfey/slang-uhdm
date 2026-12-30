module top;
  localparam C = 1;
  localparam T = 5;
  wire [7:0] o1;
  assign o1 = (C == 1) ? T : 2;
endmodule
