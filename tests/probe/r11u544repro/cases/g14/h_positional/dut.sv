module leaf #(parameter type t = logic) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int N = 4) (output logic [7:0] o);
  typedef logic [2:0] s_t;
  leaf #(.t(s_t)) u (s_t'(N), o);
endmodule
