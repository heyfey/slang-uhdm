// a $unit:: task call inside a named initial block
task automatic t(input int a, output int b);
  b = a + 1;
endtask
module dut(input int a, output int z);
  initial begin : ib
    $unit::t(a, z);
  end
endmodule
