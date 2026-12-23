// v11u500 attack: body localparam type defaulting to a port type parameter.
module leaf #(parameter type d_t = logic [2:0]) (output logic o);
  localparam type loc_t = d_t;
  localparam int L = $bits(loc_t);
  localparam int D = $bits(d_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [5:0])) u2 (.o(o2));
endmodule
