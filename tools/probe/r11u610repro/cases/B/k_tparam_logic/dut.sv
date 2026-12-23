module sub #(parameter type T = logic [7:0]) (input T p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut #(parameter type T = logic [7:0]) (input T a [2], output logic [7:0] o);
  sub #(.T(T)) u (.p(a), .o(o));
endmodule
