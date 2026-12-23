// r11u500 TB: UNTYPED localparam `W = $bits(T)` (no int typespec on the holder).
module child #(parameter type T = logic [3:0]) (output logic o);
  localparam W = $bits(T);
  localparam V = $bits(T) + 1;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.T(logic [6:0])) u2 (.o(o2));
endmodule
