// v11u500 attack: $clog2 of $bits, products and mixes of two type parameters.
module leaf #(parameter type a_t = logic [7:0], parameter type b_t = logic [2:0]) (output logic o);
  localparam int L = $clog2($bits(a_t));
  localparam int P = $bits(a_t) * $bits(b_t);
  localparam int Q = ($bits(a_t) > $bits(b_t)) ? $bits(a_t) : $bits(b_t);
  localparam int R = $bits(a_t) % 3;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.a_t(logic [30:0]), .b_t(logic [63:0])) u2 (.o(o2));
endmodule
