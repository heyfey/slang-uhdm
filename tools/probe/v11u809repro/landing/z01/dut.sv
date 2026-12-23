module leaf #(parameter int N = 4) (input logic [N:0] d, input logic [7:0] m, output logic q);
  assign q = ^d ^ m[0];
endmodule
module mid #(parameter int P = 3, parameter logic [3:0] S = 4'd2)
           (input logic [15:0] e, input logic p, output logic [3:0] q);
  leaf #(.N(P)) u0 (e[P:0] | (p ? 1'b1 << P : 1'b0), 8'd1 << S, q[0]);
  leaf #(.N(P)) u1 (e[P+1:1], {1'b1 << P, 2'b01, 4'd3 << 1}, q[1]);
  leaf #(.N(P)) u2 [1:0] (e[P:0], 8'b1 <<< 2, q[3:2]);
endmodule
module y01(input logic [15:0] e, input logic p, output logic [3:0] qa, qb);
  mid a (e, p, qa);
  mid #(.P(5), .S(4'd3)) b (e, p, qb);
endmodule
