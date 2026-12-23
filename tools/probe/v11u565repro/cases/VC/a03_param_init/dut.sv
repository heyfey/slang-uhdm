// a $unit:: call in a localparam initializer and an assignment
function automatic int f(int a);
  return a + 1;
endfunction
module dut(input int a, output int z);
  localparam int P = $unit::f(3);
  assign z = $unit::f(a) + P;
endmodule
