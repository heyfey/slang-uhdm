module ch #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module top #(parameter int M = 9) (output logic [31:0] w [2]);
  typedef logic [M-1:0] m_t;
  for (genvar g = 0; g < 2; g++) begin : gg
    ch #(.T(m_t)) c (.w(w[g]));
  end
endmodule
