module ch #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module top #(parameter int M = 9) (input logic [8:0] d, output logic o);
  typedef logic [M-1:0] m_t;
  ch #(.T(m_t)) c (.d(d), .o(o));
endmodule
