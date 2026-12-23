// v11u500 attack: $bits of a select of a signal over a type parameter.
module leaf #(parameter type d_t = logic [7:0]) (input d_t r, output logic o);
  localparam int A = $bits(r);
  localparam int B = $bits(r[0]);
  assign o = r[0];
endmodule
module dut(input logic [7:0] i, input logic [3:0] j, output logic o1, o2);
  leaf u1 (.r(i), .o(o1));
  leaf #(.d_t(logic [3:0])) u2 (.r(j), .o(o2));
endmodule
