// a $unit:: task called from two modules
task automatic t(input int a, output int b);
  int tmp;
  tmp = a * 2;
  b = tmp + 1;
endtask
module m(input int a, output int z);
  always_comb $unit::t(a, z);
endmodule
module dut(input int a, output int z, output int y);
  m u(.a(a), .z(z));
  initial $unit::t(a, y);
endmodule
