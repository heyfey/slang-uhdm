module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  function automatic T f(input T x);
    typedef struct packed { T a; logic b; } m_t;
    m_t r;
    r.a = x; r.b = 1'b0;
    return r.a;
  endfunction
  assign q = f(d);
endmodule
module dut(input logic [5:0] d, output logic [5:0] q);
  inner #(.T(logic [5:0])) u_in (.d(d), .q(q));
endmodule
