// a $unit:: task call
task automatic t(input int a, output int b);
  b = a + 1;
endtask
module dut(input int a, output int z);
  initial $unit::t(a, z);
endmodule
