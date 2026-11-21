// r11u500 TB: `$bits` of a module VARIABLE typed by a type parameter, buried in arithmetic.
module child #(parameter type T = logic [1:0]) (output logic o);
  T v;
  localparam int D = $bits(v) + 1;
  assign v = '0;
  assign o = v;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.T(logic [6:0])) u2 (.o(o2));
endmodule
