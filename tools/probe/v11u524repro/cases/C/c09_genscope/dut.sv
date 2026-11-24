module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  if (1) begin : g
    typedef struct packed { T a; logic b; } m_t;
    m_t r;
    assign r.a = d;
    assign r.b = 1'b0;
    assign q = r.a;
  end
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
