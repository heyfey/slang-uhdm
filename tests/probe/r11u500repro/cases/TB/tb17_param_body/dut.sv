// r11u500 TB: a body `parameter` (not localparam) and a value-param holder referencing it.
module child #(parameter type T = logic [2:0]) (output logic o);
  parameter int P = $bits(T);
  localparam int Q = P + 1;
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.T(logic [8:0])) u2 (.o(o2));
endmodule
