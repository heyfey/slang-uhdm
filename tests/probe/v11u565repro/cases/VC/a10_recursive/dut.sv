// a recursive $unit function calling itself through $unit::
function automatic int f(int n);
  if (n <= 1) return 1;
  return n * $unit::f(n - 1);
endfunction
module dut(input int a, output int z);
  assign z = $unit::f(a);
endmodule
