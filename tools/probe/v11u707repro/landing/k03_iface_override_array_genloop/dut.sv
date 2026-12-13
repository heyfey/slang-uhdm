package pk;
  typedef struct packed { logic [3:0] a; logic [4:0] b; } s_t;
endpackage
interface ifc #(parameter bit E = 1'b1, parameter int K = 2);
  localparam pk::s_t ICFG = '{a: {E, !E, K > 1, K < 1}, b: {E && (K == 2), E || (K != 2), K >= 0}};
  pk::s_t v;
  assign v = ICFG;
endinterface
module child #(parameter pk::s_t C = '{a: 4'h0, b: 5'h00},
               parameter pk::s_t T [2] = '{default: '0}) (output pk::s_t o, t0, t1);
  assign o = C;
  assign t0 = T[0];
  assign t1 = T[1];
endmodule
module top #(parameter bit X = 1'b1, parameter bit Y = 1'b0, parameter int Z = 4) (
  output pk::s_t o [3], output pk::s_t t [3][2], output pk::s_t g [2]);
  ifc i0 ();
  ifc #(.E(1'b0), .K(3)) i1 ();
  child #(.C('{a: {X && Y, X || Y, !X, !Y}, b: {Z > 3, Z < 3, Z == 4, X, Y}}))
    c0 (.o(o[0]), .t0(t[0][0]), .t1(t[0][1]));
  child #(.T('{'{a: {X, Y, X && Y, X || Y}, b: {5{X}}}, '{a: {4{Y}}, b: {X != Y, X == Y, 3'b010}}}))
    c1 (.o(o[1]), .t0(t[1][0]), .t1(t[1][1]));
  child c2 (.o(o[2]), .t0(t[2][0]), .t1(t[2][1]));
  for (genvar i = 0; i < 2; i++) begin : gl
    localparam pk::s_t G = '{a: {X && Y, i == 0, i != 0, X || Y}, b: {i < 1, !X, 3'b111}};
    assign g[i] = G;
  end
endmodule
