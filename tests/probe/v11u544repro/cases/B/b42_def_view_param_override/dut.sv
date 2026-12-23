module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module mid #(parameter type T = logic [3:0], parameter int P = 3) (output logic [7:0] o);
  leaf #(.t(T)) u (.i(T'(P + 9)), .o(o));
endmodule
module dut (output logic [7:0] o1, o2);
  mid m1 (.o(o1));
  mid #(.T(logic [5:0]), .P(40)) m2 (.o(o2));
endmodule
