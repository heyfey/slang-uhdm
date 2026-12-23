module dut #(parameter type T = logic [1:0]) (input T [1:0][1:0] a, output logic o);
  assign o = a[0][0][0];
endmodule
