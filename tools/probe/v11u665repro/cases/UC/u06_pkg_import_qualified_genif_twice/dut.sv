package p;
  typedef union packed { logic [7:0] v; logic signed [7:0] s; } u_t;
endpackage
module ch (input logic [7:0] i, output logic [7:0] o, q);
  import p::*;
  typedef union packed { logic [7:0] v; logic [7:0] w; } m_t;
  if (1) begin : g
    assign o = p::u_t'(i + 'd1);
    assign q = m_t'(i);
  end
endmodule
module dut (input logic [7:0] i, output logic [7:0] o1, q1, o2, q2);
  ch u1 (.i(i), .o(o1), .q(q1));
  ch u2 (.i(i), .o(o2), .q(q2));
endmodule
