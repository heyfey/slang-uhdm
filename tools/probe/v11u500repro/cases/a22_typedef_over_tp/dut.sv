// v11u500 attack: body localparam type defaulting to a typedef built over a type parameter.
module leaf #(parameter type d_t = logic [2:0]) (output logic o);
  typedef d_t [1:0] pair_t;
  localparam type lp_t = pair_t;
  localparam int L = $bits(lp_t);
  localparam int P = $bits(pair_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [5:0])) u2 (.o(o2));
endmodule
