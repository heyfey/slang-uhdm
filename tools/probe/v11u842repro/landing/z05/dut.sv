package pk;
  typedef logic [7:0] b8_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  parameter int PK = 9;
endpackage
module sub #(parameter int W = 8, parameter N = 5, parameter logic [3:0] S = 4'd3, parameter signed [7:0] M = -2) (
  input  logic [W-1:0] a,
  output logic [W-1:0] y0, y1, y2, y3, y4, y5, y6, y7, y8, y9,
  output logic [15:0]  z0, z1, z2, z3
);
  import pk::*;
  localparam int L = W / 2;
  typedef logic [W-1:0] w_t;
  assign y0 = W'(N);
  assign y1 = w_t'(N + 1);
  assign y2 = b8_t'(S);
  assign y3 = $unsigned(M);
  assign y4 = $signed(S) + a;
  assign y5 = W'($clog2(N));
  assign y6 = W'(L) + W'(PK);
  assign y7 = 8'(int'(S) * 2);
  assign y8 = signed'(S);
  assign y9 = W'(E2);
  assign z0 = 16'(M);
  assign z1 = 16'(unsigned'(M));
  assign z2 = 16'({S, S});
  assign z3 = 16'(a) + 16'(N);
  if (W > 4) begin : g
    logic [W-1:0] t;
    assign t = W'(N) ^ a;
  end
endmodule
module top (input logic [7:0] a, output logic [7:0] y [10], output logic [15:0] z [4]);
  sub #(.W(8), .N(6)) u0 (.a(a), .y0(y[0]), .y1(y[1]), .y2(y[2]), .y3(y[3]), .y4(y[4]), .y5(y[5]), .y6(y[6]), .y7(y[7]), .y8(y[8]), .y9(y[9]), .z0(z[0]), .z1(z[1]), .z2(z[2]), .z3(z[3]));
endmodule
