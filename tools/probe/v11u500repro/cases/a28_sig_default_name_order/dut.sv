// v11u500 attack: signal over a type parameter, names unlike the grid.
module leaf #(parameter type PAYLOAD = logic [6:0]) (output logic o);
  PAYLOAD zz;
  localparam int ZW = $bits(zz);
  assign zz = '0;
  assign o = zz[0];
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.PAYLOAD(logic [2:0])) u2 (.o(o2));
endmodule
