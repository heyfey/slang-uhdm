// a $unit:: parameter as a call argument
localparam int K = 3;
function automatic int f(int a);
  return a + 1;
endfunction
module dut(output int z);
  assign z = f($unit::K);
endmodule
