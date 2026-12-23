module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter logic [7:0] U = 200) (output logic [7:0] o);
  leaf u (.i(8'(U)), .o(o));
endmodule
