module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module mid #(parameter int P = 3) (output logic [7:0] o);
  leaf u (.i(8'(P + 1)), .o(o));
endmodule
module dut (output logic [7:0] o1, o2);
  mid #(.P(10)) m1 (.o(o1));
  mid #(.P(20)) m2 (.o(o2));
endmodule
