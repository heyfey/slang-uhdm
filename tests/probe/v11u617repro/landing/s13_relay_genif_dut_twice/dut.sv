module leaf #(parameter type T = logic) (input T d, output logic o);
  assign o = ^d;
endmodule
module relay #(parameter type T = logic) (input T d, output logic o);
  if (1) begin : g
    leaf #(.T(T)) l (.d(d), .o(o));
  end
endmodule
module mid #(parameter int M = 6) (input logic [M-1:0] d, output logic o);
  typedef logic [M-1:0] m_t;
  relay #(.T(m_t)) c (.d(d), .o(o));
endmodule
module dut (input logic [5:0] d, input logic [2:0] e, output logic o, p);
  mid a (.d(d), .o(o));
  mid #(.M(3)) b (.d(e), .o(p));
endmodule
