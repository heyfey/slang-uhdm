module dut (output int o);
  logic [7:0] a [4];
  localparam L = $high(a) - $low(a) + 1;
  assign o = L;
endmodule
