module dut (output int h, output int l, output int lf, output int r);
  assign h = $high(logic [7:2]);
  assign l = $low(logic [7:2]);
  assign lf = $left(bit [1:6]);
  assign r = $right(bit [1:6]);
endmodule
