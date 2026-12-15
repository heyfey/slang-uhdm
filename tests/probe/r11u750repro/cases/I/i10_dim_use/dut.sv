package pk;
  parameter int N = 12;
endpackage
module c #(parameter int W = 1) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module m (input logic [31:0] a, output logic [31:0] y);
  localparam int M = pk::N;
  logic [M-1:0] t; assign t = a[M-1:0]; assign y = t;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m u (.a(a), .y(y));
endmodule
