module leaf #(parameter type T = logic) (input T i, output logic [5:0] o);
  assign o = i;
endmodule
module mid #(parameter type T = logic [5:0]) (input T i, output logic [5:0] o);
  leaf #(.T(T)) u (.i(i), .o(o));
endmodule
module dut (input logic [5:0] i, output logic [5:0] o);
  mid m (.i(i), .o(o));
endmodule
