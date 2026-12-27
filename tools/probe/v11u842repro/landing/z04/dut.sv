`define P1(n, v) parameter int n = v
`define LP(n, v) localparam int n = v;
`define TWO(a, b) parameter int a = 1, parameter int b = 2
`define TD(n, w) typedef logic [w-1:0] n;
`define VAR(n) logic [3:0] n;
package pk;
  `LP(K0, 3)
  localparam int K1 = K0 + 1;
  `TD(byte_t, 8)
  `LP(K2, K1 * 2)
endpackage
interface bus #(`P1(W, 4), parameter int D = 2, `P1(Z, 6));
  `LP(T, W + D)
  logic [T-1:0] d;
endinterface
module sub #(parameter int A = 0, `TWO(B, C), parameter int E = 5, `P1(F, 7)) (input logic [A:0] x, output logic [F:0] y);
  localparam int L0 = A + B;
  `LP(L1, L0 + C)
  localparam int L2 = L1 + E;
  `VAR(v0)
  logic [3:0] v1;
  `VAR(v2)
  function automatic int f(input int a);
    `LP(FL, 2)
    return a + FL;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    `LP(GL, i + 1)
    localparam int GM = GL * 2;
  end
  assign v0 = 4'(L2);
  assign v1 = v0 + 4'(f(1));
  assign v2 = v1;
  assign y = (F+1)'(v2) + (F+1)'(x);
endmodule
module top (input logic [2:0] x, output logic [7:0] y);
  import pk::*;
  sub #(.A(2), .B(K0), .F(7)) u (.x(x), .y(y));
endmodule
