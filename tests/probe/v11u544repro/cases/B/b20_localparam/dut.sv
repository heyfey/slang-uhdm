module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3) (output logic [7:0] o);
  localparam int LP = P * 3;
  leaf u (.i(8'(LP + 0)), .o(o));
endmodule
