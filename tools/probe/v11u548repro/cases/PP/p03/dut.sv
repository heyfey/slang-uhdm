module m #(parameter A = 1, localparam L = A + 1, type T = int) (output T o);
  assign o = L;
endmodule
module dut (output int o);
  m u (.o(o));
endmodule
