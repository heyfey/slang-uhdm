module dut #(parameter int W = 4, type T = logic [W-1:0]) (input T a, output T o);
  assign o = a;
endmodule
