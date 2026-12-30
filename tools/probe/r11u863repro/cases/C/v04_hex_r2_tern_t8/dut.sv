module top;
  localparam C = 1;
  localparam T = 4'hA;
  wire [7:0] o1;
  assign o1 = (C == 1) ? T : 2;
endmodule
