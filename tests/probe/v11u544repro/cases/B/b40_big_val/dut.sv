module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter longint unsigned P = 64'hFFFF_FFFF_FFFF_FFF0) (output logic [7:0] o);
  leaf u (.i(64'(P + 1)), .o(o));
endmodule
