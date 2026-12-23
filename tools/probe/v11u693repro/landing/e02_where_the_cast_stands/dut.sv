package pk;
  typedef enum logic [1:0] { P0, P1, P2 } p_e;
endpackage
typedef enum logic [1:0] { U0, U1 } u_e;
interface ifc (input logic [1:0] a);
  typedef enum logic [1:0] { I0, I1, I2 } i_e;
  i_e v;
  assign v = i_e'(a);
endinterface
module sub (input logic [1:0] e, output logic [1:0] o);
  assign o = e;
endmodule
module dut (input logic [1:0] a, output logic [1:0] o [8]);
  typedef enum logic [1:0] { M0, M1, M2 } m_e;
  m_e x0, x1, x3, x4;
  m_e x2 = m_e'(2'd1);
  wire m_e w0 = m_e'(a);
  pk::p_e xp;
  u_e xu;
  assign x0 = m_e'(a);
  always_comb x1 = m_e'(a);
  assign xp = pk::p_e'(a);
  assign xu = u_e'(a);
  sub s0 (.e(m_e'(a)), .o(o[0]));
  ifc i0 (.a(a));
  function automatic m_e f(input logic [1:0] v);
    return m_e'(v);
  endfunction
  assign x3 = f(a);
  for (genvar g = 0; g < 2; g++) begin : gb
    typedef enum logic [1:0] { G0, G1 } g_e;
    g_e xg;
    m_e xm;
    assign xg = g_e'(a);
    assign xm = m_e'(a ^ 2'(g));
    assign o[6+g] = xm ^ xg;
  end
  assign x4 = m_e'(M1);
  assign o[1] = x0;
  assign o[2] = x1;
  assign o[3] = x2;
  assign o[4] = w0;
  assign o[5] = x3 ^ x4 ^ xp ^ xu ^ i0.v;
endmodule
module top (input logic [1:0] a, output logic [1:0] p [8], output logic [1:0] q [8]);
  dut d0 (a, p);
  dut d1 (~a, q);
endmodule
