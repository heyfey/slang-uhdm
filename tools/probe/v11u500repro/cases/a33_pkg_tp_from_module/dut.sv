// v11u500 attack: $bits of a package type parameter read from a module instance.
package pt2;
  parameter type pw_t = logic [6:0];
endpackage
module leaf #(parameter int K = 1) (output logic o);
  localparam int PW = $bits(pt2::pw_t) + K;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.K(3)) u2 (.o(o2));
endmodule
