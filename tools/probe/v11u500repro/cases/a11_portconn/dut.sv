// v11u500 attack: $bits(T) passed down as a value override and in a port connection.
module sub #(parameter int W = 1) (input logic [31:0] i, output logic o);
  assign o = i[0];
endmodule
module leaf #(parameter type d_t = logic [4:0]) (output logic o);
  localparam int D = $bits(d_t);
  sub #(.W($bits(d_t))) s (.i($bits(d_t)), .o(o));
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [9:0])) u2 (.o(o2));
endmodule
