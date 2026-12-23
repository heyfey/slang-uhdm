module dut(input logic [7:0] a, output int y);
  assign y = '{31: a[0], default: a[1]};
endmodule
