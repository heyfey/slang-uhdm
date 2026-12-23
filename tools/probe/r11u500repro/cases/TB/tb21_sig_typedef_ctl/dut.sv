// r11u500 TB control: `$bits` of a port typed by a module TYPEDEF over a type parameter.
module child #(parameter type T = logic [1:0]) (output logic o);
  typedef T loc_t;
  loc_t v;
  localparam int D = $bits(v);
  assign v = '0;
  assign o = v;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.T(logic [6:0])) u2 (.o(o2));
endmodule
