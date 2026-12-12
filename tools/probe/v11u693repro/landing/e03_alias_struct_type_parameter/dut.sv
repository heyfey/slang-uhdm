module leaf #(parameter type T = logic [1:0], parameter int N = 2)
    (input logic [1:0] a, output logic [1:0] o0, o1, o2, o3, o4);
  typedef enum logic [1:0] { M0, M1, M2 } m_e;
  typedef m_e alias_e;
  typedef struct packed { m_e f; logic g; } s_t;
  typedef enum logic [N-1:0] { N0, N1 } n_e;
  alias_e xa;
  s_t xs;
  T xt;
  n_e xn;
  m_e arr [2];
  assign xa = alias_e'(a);
  assign xs = '{f: m_e'(a), g: 1'b0};
  assign xt = T'(a);
  assign xn = n_e'(a);
  assign arr[0] = m_e'(a);
  assign arr[1] = m_e'(~a);
  assign o0 = xa;
  assign o1 = xs.f;
  assign o2 = xt;
  assign o3 = xn;
  assign o4 = arr[0] ^ arr[1];
endmodule
module top (input logic [1:0] a, output logic [1:0] p [5], output logic [1:0] q [5], output logic [1:0] r [5]);
  leaf #(.T(bit [1:0])) l0 (a, p[0], p[1], p[2], p[3], p[4]);
  leaf l1 (a, q[0], q[1], q[2], q[3], q[4]);
  leaf #(.T(logic [1:0]), .N(2)) l2 (~a, r[0], r[1], r[2], r[3], r[4]);
endmodule
