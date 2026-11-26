module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut (output logic [7:0] o);
  typedef logic [7:0] T;
  leaf u (.i(T'(4'sd3)), .o(o));
endmodule
