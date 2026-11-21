// r11u500 TB: overridden by a package struct; buried in arithmetic.
package pk;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } s_t;
endpackage
module child #(parameter type T = logic, localparam int W = $bits(T) * 2 - 1) (output logic o);
  assign o = '0;
endmodule
module dut(output logic o);
  child #(.T(pk::s_t)) u (.o(o));
endmodule
