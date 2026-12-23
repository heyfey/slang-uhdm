module leaf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module relay #(parameter type T = logic) (input T d, output logic [1:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    leaf #(.T(T)) l (.d(d), .o(o[k]));
  end
endmodule
module dut #(parameter int M = 6) (input logic [M-1:0] d, output logic [1:0] o);
  typedef logic [M-1:0] m_t;
  relay #(.T(m_t)) c (.d(d), .o(o));
endmodule
