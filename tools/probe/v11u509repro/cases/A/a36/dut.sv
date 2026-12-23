module dut #(parameter type T = logic, parameter n_p = 2) (input T [n_p-1:0] a, output T [n_p-1:0] o);
generate
  T [n_p-1:0] r;
  assign r = a;
  assign o = r;
endgenerate
endmodule
module top; endmodule
