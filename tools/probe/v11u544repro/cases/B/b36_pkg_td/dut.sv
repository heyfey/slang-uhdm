module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
package pk;
  typedef logic [5:0] T;
  parameter int W = 5;
endpackage
module dut #(parameter int P = 7) (output logic [7:0] o1, o2);
  leaf u1 (.i(pk::T'(P + 1)), .o(o1));
  leaf u2 (.i(pk::W'(P + 1)), .o(o2));
endmodule
