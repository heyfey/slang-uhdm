module dut #(parameter type T = logic, parameter n_p = 2) (input T [n_p-1:0] a, output T [n_p-1:0] o);
  if (n_p > 0) begin : g
    T [n_p-1:0] r;
    assign r = a;
  end
  assign o = a;
endmodule
module top; endmodule
