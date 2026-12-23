// v11u500 attack: $bits of an unpacked array and of a packed array declared over a type parameter.
module leaf #(parameter type d_t = logic [2:0]) (output logic o);
  d_t ua [4];
  d_t [1:0] pa;
  localparam int U = $bits(ua);
  localparam int P = $bits(pa);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [5:0])) u2 (.o(o2));
endmodule
