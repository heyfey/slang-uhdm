module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 3) (output logic [7:0] o);
  typedef bit [7:0] bt;
  leaf u (.i(bt'(P)), .o(o));
endmodule
