module top;
  localparam C = 1;
  localparam T = 300;
  wire [39:0] o;
  wire [3:0] n;
  assign o = (C == 1) ? T : 2;
  assign n = (C != 1) ? 2 : T;
endmodule
