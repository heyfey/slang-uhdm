module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
