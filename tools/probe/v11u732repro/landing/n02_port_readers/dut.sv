package pq;
  typedef struct packed { int unsigned idx; logic [31:0] lo; } rule_t;
  typedef struct packed { int unsigned N; int unsigned M; } cfg_t;
endpackage
module ctyped #(parameter pq::cfg_t Cfg = '{N: 2, M: 1}, parameter type rule_t = logic)
  (input rule_t [Cfg.N-1:0] m_i, output logic [127:0] o);
  assign o = m_i;
endmodule
module cdirect (input pq::rule_t [1:0] m_i, output logic [127:0] o);
  assign o = m_i;
endmodule
module cone (input pq::rule_t m_i, output logic [63:0] o);
  assign o = m_i;
endmodule
module cflat (input logic [127:0] m_i, input logic [127:0] n_i, output logic [127:0] o);
  assign o = m_i ^ n_i;
endmodule
module relay #(parameter type rule_t = logic) (input rule_t [1:0] m_i, output logic [127:0] o);
  ctyped #(.Cfg('{N: 2, M: 1}), .rule_t(rule_t)) inner (.m_i(m_i), .o(o));
endmodule
module dut (output logic [127:0] o [7], output logic [63:0] p);
  typedef pq::rule_t r_t;
  localparam pq::cfg_t Cfg = '{N: 2, M: 1};
  localparam r_t [1:0] A = '{'{idx: 32'd0, lo: 32'h10}, '{idx: 32'd1, lo: 32'h20}};
  localparam r_t [1:0] B = '{'{idx: 32'd2, lo: 32'h30}, '{idx: 32'd3, lo: 32'h40}};
  ctyped #(.Cfg(Cfg), .rule_t(r_t)) u0 (.m_i(A), .o(o[0]));
  ctyped #(.Cfg(Cfg), .rule_t(r_t)) u1 (.m_i(A), .o(o[1]));
  cdirect u2 (.m_i(A), .o(o[2]));
  cone u3 (.m_i(A[1]), .o(p));
  cflat u4 (.m_i(A), .n_i(B), .o(o[3]));
  relay #(.rule_t(r_t)) u5 (.m_i(B), .o(o[4]));
  if (1) begin : g
    cdirect ug (.m_i(B), .o(o[5]));
  end
  cdirect u6 (A, o[6]);
endmodule
