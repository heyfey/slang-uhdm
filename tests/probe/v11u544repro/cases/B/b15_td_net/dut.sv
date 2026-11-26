module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (input logic [7:0] x, output logic [7:0] o);
  typedef logic [7:0] T;
  leaf u (.i(T'(x)), .o(o));
endmodule
